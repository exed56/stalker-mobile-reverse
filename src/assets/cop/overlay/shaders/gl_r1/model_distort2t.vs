#include "common.h"
#include "r1_vs.h"
#include "in_model.h"

void main()
{
	r1_vs_begin();
	v_model	v	= r1_model();
	gl_Position	= mul(m_WVP, v.P);
	v_t0.xy	= v.tc.xy;
	float3	dir_v	= normalize(mul(m_WV,v.P));
	float3	norm_v	= normalize(mul(m_WV,v.N));
	v_c0	= float4(abs(dot(dir_v,norm_v)));
	v_t1.xy	= v_c0.xy;
}
