#include "common.h"
#include "r1_vs.h"
#include "in_model.h"

void main()
{
	r1_vs_begin();
	v_model	v	= r1_model();
	gl_Position	= mul(m_WVP, v.P);
	v_c0	= float4(0.0);
}
