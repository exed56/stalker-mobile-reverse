#include "common.h"
#include "r1_vs.h"
#include "in_model.h"

void main()
{
	r1_vs_begin();
	v_model	v	= r1_model();
	float4	pos	= v.P;
	float3	pos_w	= mul(m_W, pos);
	float3	norm_w	= normalize(mul(m_W, v.N));
	gl_Position	= mul(m_WVP, pos);
	v_t0.xy	= v.tc.xy;
	float4	tc1;
	float2	tc2;
	v_c0	= calc_spot(tc1, tc2, float4(pos_w,1.0), norm_w);
	v_t1	= tc1;
	v_t2.xy	= tc2;
}
