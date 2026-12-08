#include "common.h"
#include "r1_vs.h"
#include "in_model.h"

void main()
{
	r1_vs_begin();
	v_model	v	= r1_model();
	float4	pos	= v.P;
	float3	pos_w	= mul(m_W, pos);
	float3	norm_w	= normalize(mul(m_W, v.N));
	gl_Position	= mul(m_WVP, pos);
	v_t0.xy	= v.tc.xy;
	v_t1.xyz	= calc_reflection(pos_w, norm_w);
	v_t2	= calc_model_lmap(pos_w);
	v_c0.rgb	= calc_sun(norm_w);
	v_c1	= float4(calc_model_lq_lighting(norm_w),m_plmap_clamp[0].w);
	v_fog.x	= calc_fogging(float4(pos_w,1.0));
}
