#include "common.h"
#include "r1_vs.h"
#include "in_tree.h"

void main()
{
	r1_vs_begin();
	tree_v	t	= tree_vertex(false);
	float3	f_N	= normalize(t.N);
	gl_Position	= mul(m_VP, t.pos);
	v_t0.xy	= t.tc;
	float4	tc1;
	float2	tc2;
	v_c0	= calc_spot(tc1, tc2, t.pos, f_N);
	v_t1	= tc1;
	v_t2.xy	= tc2;
}
