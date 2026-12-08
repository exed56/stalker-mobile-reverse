#include "common.h"
#include "r1_vs.h"
#include "in_vert.h"

void main()
{
	r1_vs_begin();
	gl_Position	= mul(m_VP, a_P);
	v_c0	= unpack_D3DCOLOR(a_C)*0.3;
	v_fog.x	= calc_fogging(a_P);
}
