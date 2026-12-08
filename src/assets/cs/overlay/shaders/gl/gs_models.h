#ifndef GS_MODELS_H
#define GS_MODELS_H
uniform float4	m_affects;
uniform float4	m_timearrow;
uniform float4	m_timearrow2;
uniform float4	m_digiclock;
uniform float4	m_actor_params;
uniform float4	m_hud_params;
uniform float4	m_zoom_deviation;

float gs_noise(float2 co)
{
	return frac(sin(dot(co, float2(12.9898,78.233))) * 43758.5453) * 0.5;
}

float2 gs_rotate(float2 tc, float s, float c)
{
	if (abs(s) + abs(c) < 0.0001)
		return tc;
	float2	p	= tc - 0.5;
	return float2(p.x*c + p.y*s, -p.x*s + p.y*c) + 0.5;
}

float3 gs_interference(float2 tc)
{
	return float3(gs_noise(tc*timers.z) * m_affects.x * m_affects.x * 30.0);
}

float2 gs_lens_tc(float2 tc)
{
	return float2((tc.x-0.5)*m_hud_params.x+0.5+m_zoom_deviation.x, 1.0-(tc.y+m_zoom_deviation.y));
}

float gs_lens_alpha()
{
	return min(m_hud_params.y, m_hud_params.w);
}
#endif
