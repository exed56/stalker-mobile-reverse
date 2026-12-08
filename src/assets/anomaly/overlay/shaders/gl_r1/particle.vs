#include "common.h"
#include "r1_vs.h"
#include "in_lit.h"

void main()
{
	r1_vs_begin();
	gl_Position	= mul(m_WVP, a_P);
	v_t0.xy	= a_uv;
	v_c0	= unpack_D3DCOLOR(a_C)*0.75;
	v_fog.x	= calc_fogging(a_P);
}
