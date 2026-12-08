#include "common.h"
#include "r1_vs.h"
#include "in_vert.h"

void main()
{
	r1_vs_begin();
	float4	T	= unpack_D3DCOLOR(a_T);
	float4	B	= unpack_D3DCOLOR(a_B);
	gl_Position	= mul(m_VP, a_P);
	v_t0.xy	= unpack_tc_base(a_uv,T.w,B.w);
	v_fog.x	= calc_fogging(a_P);
}
