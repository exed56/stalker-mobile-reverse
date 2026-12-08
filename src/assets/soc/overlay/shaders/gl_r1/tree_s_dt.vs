#include "common.h"
#include "r1_vs.h"
#include "in_tree.h"

void main()
{
	r1_vs_begin();
	tree_v	t	= tree_vertex(false);
	gl_Position	= mul(m_VP, t.pos);
	float2	dt	= calc_detail(t.pos.xyz);
	v_fog.x	= calc_fogging(t.pos);
	v_c0	= float4(tree_light(t,false),dt.x);
	v_c1	= float4(dt.y);
	v_t0.xy	= t.tc;
	v_t1.xy	= t.tc*dt_params.xy;
}
