invariant gl_Position;

layout(location = 0) out float4 v_c0;
layout(location = 1) out float4 v_c1;
layout(location = 2) out float4 v_t0;
layout(location = 3) out float4 v_t1;
layout(location = 4) out float4 v_t2;
layout(location = 5) out float4 v_t3;
layout(location = 6) out float4 v_fog;
layout(location = 7) out float4 v_t4;

void r1_vs_begin()
{
	v_c0	= float4(0.0);
	v_c1	= float4(0.0);
	v_t0	= float4(0.0);
	v_t1	= float4(0.0);
	v_t2	= float4(0.0);
	v_t3	= float4(0.0);
	v_fog	= float4(1.0);
	v_t4	= float4(1.0);
}

bool r1_is_tl()
{
	return r1_state.z > 0.0;
}

float4 r1_rt_pos(float4 p)
{
	return float4(p.x*abs(r1_state.z)*2.0-1.0, p.y*r1_state.w*2.0-1.0, p.z, 1.0);
}

float4 r1_ui_pos(float4 p)
{
	float2 q = p.xy + 0.5;
	return float4(q.x*abs(r1_state.z)*2.0-1.0, 1.0-q.y*r1_state.w*2.0, p.z, 1.0);
}
