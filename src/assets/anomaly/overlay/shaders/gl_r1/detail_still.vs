#include "common.h"
#include "r1_vs.h"
#include "in_detail.h"

void main()
{
	r1_vs_begin();
	int		i	= int(a_misc.w);
	float4	m0	= array[i+0];
	float4	m1	= array[i+1];
	float4	m2	= array[i+2];
	float4	c0	= array[i+3];
	float4	pos	= float4(dot(m0, a_P), dot(m1, a_P), dot(m2, a_P), 1.0);
	gl_Position	= mul(m_WVP,pos);
	v_fog.x	= calc_fogging(pos);
	v_c0	= c0;
	v_t0.xy	= (a_misc * consts).xy;
}
