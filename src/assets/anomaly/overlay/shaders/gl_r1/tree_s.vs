#include "common.h"
#include "r1_vs.h"
#include "in_tree.h"

void main()
{
	r1_vs_begin();
	tree_v	t	= tree_vertex(false);
	gl_Position	= mul(m_VP, t.pos);
	v_fog.x	= calc_fogging(t.pos);
	v_c0.rgb	= tree_light(t,false);
	v_t0.xy	= t.tc;
}
