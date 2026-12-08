#include "common.h"
#include "r1_vs.h"
#include "in_vert.h"

void main()
{
	r1_vs_begin();
	float4	N	= unpack_D3DCOLOR(a_N);
	float4	T	= unpack_D3DCOLOR(a_T);
	float4	B	= unpack_D3DCOLOR(a_B);
	float4	C	= unpack_D3DCOLOR(a_C);
	float3	n	= unpack_normal(N);
	gl_Position	= mul(m_VP, a_P);
	v_t0.xy	= unpack_tc_base(a_uv,T.w,B.w);
	float4	tc1;
	float2	tc2;
	v_c0	= calc_spot(tc1, tc2, a_P, n);
	v_t1	= tc1;
	v_t2.xy	= tc2;
}
