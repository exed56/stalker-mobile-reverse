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
	float	base	= m1.w;
	float	dp	= calc_cyclic(dot(pos,wave));
	float	H	= pos.y - base;
	float	frac	= a_misc.z*consts.x;
	float	inten	= H * dp;
	float2	result	= calc_xz_wave(dir2D.xz*inten,frac);
	pos	= float4(pos.x+result.x, pos.y, pos.z+result.y, 1.0);
	gl_Position	= mul(m_WVP,pos);
	v_fog.x	= calc_fogging(pos);
	float	dpc	= max(0.0, dp);
	v_c0	= c0 * (consts.w+consts.z*dpc*frac);
	v_t0.xy	= (a_misc * consts).xy;
}
