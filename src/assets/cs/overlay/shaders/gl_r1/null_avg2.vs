#include "common.h"
#include "r1_vs.h"
#include "in_tl.h"

void main()
{
	r1_vs_begin();
	gl_Position	= r1_rt_pos(a_P);
	v_t0.xy	= a_T0.xy;
	v_t1.xy	= a_T1.xy;
}
