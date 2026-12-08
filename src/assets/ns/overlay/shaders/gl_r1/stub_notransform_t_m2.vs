#include "common.h"
#include "r1_vs.h"
layout(location = POSITION)	in float4	a_P;
layout(location = COLOR0)	in float4	a_C;
layout(location = TEXCOORD0)	in float2	a_uv;

void main()
{
	r1_vs_begin();
	if (r1_is_tl())
		gl_Position	= r1_ui_pos(a_P);
	else
		gl_Position	= mul(m_WVP, float4(a_P.xyz,1.0));
	float4	C	= unpack_D3DCOLOR(a_C);
	v_c0	= float4(C.rgb*2.0,1.0);
	v_t0.xy	= a_uv;
}
