#include "common.h"
#include "r1_vs.h"
#include "in_tl.h"

void main()
{
	r1_vs_begin();
	gl_Position	= r1_rt_pos(a_P);
	v_c0	= unpack_D3DCOLOR(a_C0);
	v_c1	= unpack_D3DCOLOR(a_C1);
	v_t0.xy	= a_T0.xy;
	v_t1.xy	= a_T1.xy;
	v_t2.xy	= a_T2.xy;
}
