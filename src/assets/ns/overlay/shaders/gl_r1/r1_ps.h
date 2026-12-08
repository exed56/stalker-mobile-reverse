layout(location = 0) out float4 SV_Target;

layout(location = 0) in float4 v_c0;
layout(location = 1) in float4 v_c1;
layout(location = 2) in float4 v_t0;
layout(location = 3) in float4 v_t1;
layout(location = 4) in float4 v_t2;
layout(location = 5) in float4 v_t3;
layout(location = 6) in float4 v_fog;
layout(location = 7) in float4 v_t4;

float4 r1_aref(float4 c)
{
	if (r1_state.x >= 0.0 && c.a <= r1_state.x)
		discard;
	if (r1_state.y > 1.5)
	{
		float	sky	= 1.0 - saturate(v_fog.x);
		sky	*= sky;
		c.a	= r1_state.y < 2.5 ? sky : (r1_state.y < 3.5 ? 0.0 : c.a*(1.0-sky));
	}
	return c;
}

float4 r1_out(float4 c)
{
	c = r1_aref(c);
	if (r1_state.y > 0.5 && (r1_state.y < 2.5 || r1_state.y > 3.5))
		c.rgb = lerp(fog_color.rgb, c.rgb, saturate(v_fog.x));
	return c;
}
