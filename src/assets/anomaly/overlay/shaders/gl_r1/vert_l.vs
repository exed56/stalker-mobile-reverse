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
	float3	L_final	= C.rgb + v_hemi(n)*N.w + (L_ambient.rgb*2.0);
	v_c0	= float4(L_final, C.w);
}
