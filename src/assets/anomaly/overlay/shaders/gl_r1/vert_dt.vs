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
	float3	L_final	= C.rgb + v_hemi(n)*N.w + v_sun(n)*C.w + (L_ambient.rgb*2.0);
	float2	dt	= calc_detail(a_P.xyz);
	v_t0.xy	= unpack_tc_base(a_uv,T.w,B.w);
	v_t1.xy	= v_t0.xy*dt_params.xy;
	v_c0	= float4(L_final,dt.x);
	v_c1	= float4(dt.y);
	v_fog.x	= calc_fogging(a_P);
}
