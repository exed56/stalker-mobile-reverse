#include "common.h"
#include "r1_vs.h"
#include "in_lit.h"

void main()
{
	r1_vs_begin();
	float3	P	= a_P.xyz;
	float	d	= length(eye_position-P);
	float	s	= lerp(0.003,0.011,min(d/100.0,1.0));
	P	-= normalize(eye_direction + normalize(P-eye_position)) * s;
	float4	P4	= float4(P,1.0);
	gl_Position	= mul(m_VP, P4);
	float3	n	= normalize(eye_position - a_P.xyz);
	v_t0.xy	= a_uv;
	float4	tc1;
	float2	tc2;
	v_c0	= calc_spot(tc1, tc2, P4, n);
	v_t1	= tc1;
	v_t2.xy	= tc2;
}
