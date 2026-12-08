#include "common.h"
#include "r1_vs.h"
layout(location = POSITION) in float4 a_P;
uniform float4 tfactor;

void main()
{
	r1_vs_begin();
	gl_Position	= mul(m_WVP, a_P);
	v_c0	= tfactor;
}
