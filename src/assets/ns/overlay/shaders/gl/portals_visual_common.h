// «Народная солянка»: общий заголовок шейдеров порталов мода (portals_visual_common.h, DX11) для GL.
// Вход — частицы (tc, цвет) и, у программы portals_world, мировое положение. Второй выход OGSR (additional) не нужен.
#ifndef PORTALS_VISUAL_COMMON_H
#define PORTALS_VISUAL_COMMON_H
#undef USE_SOFT_PARTICLES

struct portals_v2p
{
	float2 tc0;
	float4 c;
	float fog;
	float3 wpos;
};

struct portals_out
{
	float4 main;
	float4 additional;
};

layout(location = TEXCOORD0) in float2 portals_in_tc;
layout(location = COLOR0) in float4 portals_in_c;
#ifdef PORTALS_WORLD_INPUT
layout(location = TEXCOORD2) in float3 portals_in_wpos;
#endif
out vec4 SV_Target;

void ns_clip(float x) { if (x < 0.0) discard; }

float portals_hash11(float value) { return frac(sin(value * 127.1) * 43758.5453123); }
float portals_hash21(float2 value) { return frac(sin(dot(value, float2(127.1, 311.7))) * 43758.5453123); }

float portals_noise1(float value)
{
	float cell = floor(value);
	float fraction = frac(value);
	fraction = fraction * fraction * (3.0 - 2.0 * fraction);
	return lerp(portals_hash11(cell), portals_hash11(cell + 1.0), fraction);
}

float portals_noise2(float2 value)
{
	float2 cell = floor(value);
	float2 fraction = frac(value);
	fraction = fraction * fraction * (3.0 - 2.0 * fraction);
	float a = portals_hash21(cell);
	float b = portals_hash21(cell + float2(1.0, 0.0));
	float c = portals_hash21(cell + float2(0.0, 1.0));
	float d = portals_hash21(cell + float2(1.0, 1.0));
	return lerp(lerp(a, b, fraction.x), lerp(c, d, fraction.x), fraction.y);
}

float portals_fbm1(float value)
{
	return portals_noise1(value) * 0.5714286 + portals_noise1(value * 2.07 + 17.0) * 0.2857143
		+ portals_noise1(value * 4.31 + 43.0) * 0.1428571;
}

float portals_rounded_box(float2 position, float2 half_size, float radius)
{
	float2 q = abs(position) - half_size + radius;
	return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
}

float portals_line_aa(float distance_to_line, float width)
{
	float aa = max(fwidth(distance_to_line), 0.0007);
	return 1.0 - smoothstep(width - aa, width + aa, distance_to_line);
}

float portals_selected_face(bool is_front_face, float reverse_selector)
{
	float front = is_front_face ? 1.0 : 0.0;
	return lerp(front, 1.0 - front, step(0.5, reverse_selector));
}

float3 portals_local_view_vector(float2 uv, float3 wpos)
{
	float2 uv_dx = dFdx(uv);
	float2 uv_dy = dFdy(uv);
	float det_v = uv_dx.x * uv_dy.y - uv_dx.y * uv_dy.x;
	float safe_det = (abs(det_v) < 0.000001) ? ((det_v < 0.0) ? -0.000001 : 0.000001) : det_v;
	float3 pos_dx = dFdx(wpos);
	float3 pos_dy = dFdy(wpos);
	float3 tangent_u = (pos_dx * uv_dy.y - pos_dy * uv_dx.y) / safe_det;
	float3 tangent_v = (-pos_dx * uv_dy.x + pos_dy * uv_dx.x) / safe_det;
	float3 center = wpos - tangent_u * (uv.x - 0.5) - tangent_v * (uv.y - 0.5);
	float3 nrm = normalize(cross(tangent_u, tangent_v));
	float3 to_eye = normalize(eye_position.xyz - center);
	if (dot(nrm, to_eye) < 0.0)
		nrm = -nrm;
	float3 view_from_center = normalize(eye_position.xyz - center);
	return float3(dot(view_from_center, normalize(tangent_u)), dot(view_from_center, normalize(tangent_v)),
		saturate(dot(view_from_center, nrm)));
}

portals_out portals_main(portals_v2p pin, bool is_front_face);

void main()
{
	portals_v2p I;
	I.tc0 = portals_in_tc;
	I.c = portals_in_c;
	I.fog = 1.0;
#ifdef PORTALS_WORLD_INPUT
	I.wpos = portals_in_wpos;
#else
	I.wpos = float3(0.0, 0.0, 0.0);
#endif
	portals_out O = portals_main(I, gl_FrontFacing);
	SV_Target = O.main;
}
#endif
