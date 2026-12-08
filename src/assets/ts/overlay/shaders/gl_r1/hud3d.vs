#include "common.h"
#include "r1_vs.h"
layout(location = POSITION) in float4 a_P;
layout(location = TEXCOORD0) in float2 a_uv;

void main()
{
	r1_vs_begin();
	gl_Position	= mul(m_WVP, float4(a_P.xyz,1.0));
	v_t0.xy	= a_uv;
}
