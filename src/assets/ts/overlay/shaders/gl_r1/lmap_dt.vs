#include "common.h"
#include "r1_vs.h"
#include "in_lmap.h"

void main()
{
	r1_vs_begin();
	float4	N	= unpack_D3DCOLOR(a_N);
	float4	T	= unpack_D3DCOLOR(a_T);
	float4	B	= unpack_D3DCOLOR(a_B);
	float3	n	= unpack_normal(N);
	gl_Position	= mul(m_VP, a_P);
	float2	dt	= calc_detail(a_P.xyz);
	v_t0.xy	= unpack_tc_base(a_uv0,T.w,B.w);
	v_t1.xy	= unpack_tc_lmap(a_uv1);
	v_t2.xy	= v_t1.xy;
	v_t3.xy	= v_t0.xy*dt_params.xy;
	v_c0	= float4(v_hemi(n),dt.x);
	v_c1	= float4(v_sun(n),dt.y);
	v_fog.x	= calc_fogging(a_P);
}
