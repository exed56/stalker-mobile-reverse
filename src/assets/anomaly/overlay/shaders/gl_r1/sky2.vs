#include "common.h"
#include "r1_vs.h"
layout(location = POSITION) in float4 a_P;
layout(location = COLOR0) in float4 a_C;
layout(location = TEXCOORD0) in float3 a_tc0;
layout(location = TEXCOORD1) in float3 a_tc1;

void main()
{
	r1_vs_begin();
	float4	tpos	= float4(a_P.xyz*1000.0, 1.0);
	float4	hpos	= mul(m_WVP, tpos);
	hpos.z	= hpos.w;
	gl_Position	= hpos;
	v_c0	= unpack_D3DCOLOR(a_C);
	v_c0.rgb	= saturate(v_c0.rgb*2.0);
	v_t0.xyz	= a_tc0;
	v_t1.xyz	= a_tc1;
}
