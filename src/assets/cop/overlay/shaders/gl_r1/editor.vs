#include "common.h"
#include "r1_vs.h"
layout(location = POSITION) in float4 a_P;
layout(location = COLOR0) in float4 a_C;
uniform float4 tfactor;

void main()
{
	r1_vs_begin();
	gl_Position	= mul(m_WVP, a_P);
	v_c0	= tfactor*unpack_D3DCOLOR(a_C);
}
