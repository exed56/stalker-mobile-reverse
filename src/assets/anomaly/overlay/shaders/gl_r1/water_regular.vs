#include "common.h"
#include "r1_vs.h"
#include "in_vert.h"
#include "shared\waterconfig.h"
#include "shared\watermove.h"

void main()
{
	r1_vs_begin();
	float4	Nc	= unpack_D3DCOLOR(a_N);
	float4	Tc	= unpack_D3DCOLOR(a_T);
	float4	Bc	= unpack_D3DCOLOR(a_B);
	float4	C	= unpack_D3DCOLOR(a_C);
	float4	P	= watermove(a_P);
	float2	tbase	= unpack_tc_base(a_uv,Tc.w,Bc.w);
	float3	N	= unpack_bx2(Nc.xyz);
	float3	T	= unpack_bx2(Tc.xyz);
	float3	B	= unpack_bx2(Bc.xyz);
	float3x3	xform	= mul(float3x3(m_W), float3x3(T,B,N));
	float3	L_final	= C.rgb + v_hemi(N)*Nc.w + v_sun(N)*C.w + (L_ambient.rgb*2.0);
	float	fog	= saturate(calc_fogging(a_P));
	gl_Position	= mul(m_VP, P);
	v_t0	= float4(tbase, watermove_tc(tbase*W_DISTORT_BASE_TILE_0, P.xz, W_DISTORT_AMP_0));
	v_t1.xy	= watermove_tc(tbase*W_DISTORT_BASE_TILE_1, P.xz, W_DISTORT_AMP_1);
	v_t2.xyz	= xform[0];
	v_t3.xyz	= xform[1];
	v_t4.xyz	= xform[2];
	v_c1.xyz	= P.xyz - eye_position;
	v_c0	= float4(L_final, fog);
	v_fog.x	= fog;
}
