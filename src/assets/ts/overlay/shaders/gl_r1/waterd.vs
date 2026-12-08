#include "common.h"
#include "r1_vs.h"
#include "in_vert.h"
#include "shared\waterconfig.h"
#include "shared\watermove.h"

void main()
{
	r1_vs_begin();
	float4	T	= unpack_D3DCOLOR(a_T);
	float4	B	= unpack_D3DCOLOR(a_B);
	float4	P	= watermove(a_P);
	v_t0.xy	= unpack_tc_base(a_uv,T.w,B.w);
	v_t1.xy	= watermove_tc(v_t0.xy*W_DISTORT_BASE_TILE_0, P.xz, W_DISTORT_AMP_0);
	v_t2.xy	= watermove_tc(v_t0.xy*W_DISTORT_BASE_TILE_1, P.xz, W_DISTORT_AMP_1);
	gl_Position	= mul(m_VP, P);
}
