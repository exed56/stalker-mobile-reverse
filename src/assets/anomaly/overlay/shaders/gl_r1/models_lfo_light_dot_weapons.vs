#include "common.h"
#include "r1_vs.h"
#include "in_model.h"

void main()
{
	r1_vs_begin();
	v_model	v	= r1_model();
	float4	hpos	= mul(m_WVP, v.P);
	gl_Position	= hpos;
	v_t0.xy	= v.tc.xy;
	float4	pos2d;
	pos2d.x	= (hpos.x + hpos.w)*0.5;
	pos2d.y	= (hpos.w - hpos.y)*0.5;
	pos2d.z	= hpos.z;
	pos2d.w	= hpos.w;
	pos2d.xyz	= pos2d.xyz / pos2d.w;
	v_t1	= pos2d;
	float3	dir_v	= normalize(mul(m_WV, v.P));
	float3	norm_v	= normalize(mul(m_WV, v.N));
	v_c0	= float4(abs(dot(dir_v, norm_v)));
}
