#include "common.h"
#include "r1_vs.h"
#include "in_vert.h"

void main()
{
	r1_vs_begin();
	float4	N	= unpack_D3DCOLOR(a_N);
	float4	T	= unpack_D3DCOLOR(a_T);
	float4	B	= unpack_D3DCOLOR(a_B);
	gl_Position	= mul(m_WVP, a_P);
	v_t0.xy	= unpack_tc_base(a_uv,T.w,B.w);
	float3	dir_v	= normalize(mul(m_WV,a_P));
	float3	norm_v	= normalize(mul(m_WV,unpack_normal(N)));
	v_c0	= float4(abs(dot(dir_v,norm_v)));
}
