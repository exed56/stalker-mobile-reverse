#include "common.h"
#include "r1_vs.h"
#include "in_tree.h"

void main()
{
	r1_vs_begin();
	tree_v	t	= tree_vertex(true);
	t.N	= normalize(t.N);
	gl_Position	= mul(m_VP, t.pos);
	v_fog.x	= calc_fogging(t.pos);
	v_c0	= float4(tree_light(t,true),1.0);
	v_t0.xy	= t.tc;
}
