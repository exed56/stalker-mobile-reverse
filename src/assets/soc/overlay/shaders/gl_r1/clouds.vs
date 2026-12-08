#include "common.h"
#include "r1_vs.h"
layout(location = POSITION) in float4 a_P;
layout(location = COLOR0) in float4 a_dir;
layout(location = COLOR1) in float4 a_color;

void main()
{
	r1_vs_begin();
	gl_Position	= mul(m_WVP, a_P);
	float4	dir	= unpack_D3DCOLOR(a_dir);
	float4	color	= unpack_D3DCOLOR(a_color);
	color.w	*= pow(a_P.y,25.0);
	float2	d0	= dir.xy*2.0-1.0;
	float2	d1	= dir.wz*2.0-1.0;
	v_c0	= color;
	v_t0.xy	= a_P.xz * 0.7 + d0*timers.z*(2.0*0.05);
	v_t1.xy	= a_P.xz * 2.8 + d1*timers.z*(2.0*0.025);
}
