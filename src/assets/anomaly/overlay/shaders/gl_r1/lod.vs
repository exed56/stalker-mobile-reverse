#include "common.h"
#include "r1_vs.h"
#include "in_lod.h"

void main()
{
	r1_vs_begin();
	float4	sun_af	= unpack_D3DCOLOR(a_sun_af);
	float4	rgbh0	= unpack_D3DCOLOR(a_rgbh0);
	float4	rgbh1	= unpack_D3DCOLOR(a_rgbh1);
	float	factor	= sun_af.w;
	float4	pos	= float4(lerp(a_pos0,a_pos1,factor),1.0);
	gl_Position	= mul(m_VP, pos);
	v_t0.xy	= a_tc0;
	v_t1.xy	= a_tc1;
	v_t2.xy	= a_tc0;
	v_t3.xy	= a_tc1;
	float3	normal	= normalize(lerp(a_n0,a_n1,factor));
	normal.y	+= 1.0;
	normal	= normalize(normal);
	float4	rgbh	= lerp(rgbh0,rgbh1,factor)*1.55;
	float	sun	= lerp(sun_af.x, sun_af.y, factor)*1.55;
	float	sun_c	= 1.0 + 0.7 * dot(normal, L_sun_dir_w);
	float3	L_final	= rgbh.rgb + L_hemi_color.rgb * rgbh.w + L_sun_color * sun * sun_c + (L_ambient.rgb*2.0);
	v_c0	= float4(L_final,sun_af.z);
	v_c1	= float4(factor);
	v_fog.x	= calc_fogging(pos);
}
