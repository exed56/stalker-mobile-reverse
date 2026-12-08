#include "common.h"
#include "r1_vs.h"
#include "in_vert.h"
#include "shared\waterconfig.h"
#include "shared\watermove.h"

void main()
{
	r1_vs_begin();
	float4	N	= unpack_D3DCOLOR(a_N);
	float4	T	= unpack_D3DCOLOR(a_T);
	float4	B	= unpack_D3DCOLOR(a_B);
	float4	C	= unpack_D3DCOLOR(a_C);
	float3	n	= unpack_normal(N);
	float4	P	= watermove(a_P);
	float	amount;
	float3	tc_refl	= waterrefl(amount, P.xyz, n);
	v_t0.xy	= unpack_tc_base(a_uv,T.w,B.w);
	v_t1.xyz	= tc_refl;
	float3	L_final	= C.rgb + v_hemi(n)*N.w + v_sun(n)*C.w + (L_ambient.rgb*2.0);
	gl_Position	= mul(m_VP, P);
	v_c0	= float4(L_final,amount);
	v_fog.x	= calc_fogging(P);
}
