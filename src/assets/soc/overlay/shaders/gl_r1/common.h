#ifndef COMMON_H
#define COMMON_H

#include "shared\common.h"

uniform float4		L_dynamic_props;
uniform float4		L_dynamic_color;
uniform float4		L_dynamic_pos;
uniform float4x4	L_dynamic_xform;
uniform float4x4	m_plmap_xform;
uniform float4		m_plmap_clamp[2];
uniform float4		r1_state;
uniform float3		eye_direction;

uniform sampler2D	s_base;
uniform samplerCube	s_env;
uniform sampler2D	s_lmap;
uniform sampler2D	s_hemi;
uniform sampler2D	s_att;
uniform sampler2D	s_detail;

struct v_model
{
	float4	P;
	float3	N;
	float3	T;
	float3	B;
	float2	tc;
};

float3	unpack_normal	(float3 v)	{ return 2.0*v-1.0; }
float3	unpack_normal	(float4 v)	{ return 2.0*v.xyz-1.0; }
float3	unpack_bx2		(float3 v)	{ return 2.0*v-1.0; }
float4	unpack_D3DCOLOR	(float4 c)	{ return c.bgra; }
float2	unpack_tc_base	(float2 tc, float du, float dv)	{ return (tc + float2(du,dv))*(32.0/32768.0); }
float2	unpack_tc_lmap	(float2 tc)	{ return tc*(1.0/32768.0); }

float	calc_fogging	(float4 w_pos)	{ return dot(w_pos,fog_plane); }
float2	calc_detail		(float3 w_pos)
{
	float	dtl	= distance(w_pos,eye_position)*dt_params.w;
			dtl	= min(dtl*dtl, 1.0);
	return	float2(1.0-dtl, 0.5*dtl);
}
float3	calc_reflection	(float3 pos_w, float3 norm_w)	{ return reflect(normalize(pos_w-eye_position), norm_w); }
float4	calc_spot		(out float4 tc_lmap, out float2 tc_att, float4 w_pos, float3 w_norm)
{
	float4	s_pos	= mul(L_dynamic_xform, w_pos);
	tc_lmap			= s_pos.xyww;
	tc_att			= float2(s_pos.z, s_pos.z);
	float3	L_dir_n	= normalize(w_pos.xyz - L_dynamic_pos.xyz);
	float	L_scale	= dot(w_norm,-L_dir_n);
	return	L_dynamic_color*L_scale*saturate(calc_fogging(w_pos));
}
float4	calc_point		(out float2 tc_att0, out float2 tc_att1, float4 w_pos, float3 w_norm)
{
	float3	L_dir_n	= normalize(w_pos.xyz - L_dynamic_pos.xyz);
	float	L_scale	= dot(w_norm,-L_dir_n);
	float3	L_tc	= (w_pos.xyz - L_dynamic_pos.xyz) * L_dynamic_pos.w + 0.5;
	tc_att0			= L_tc.xz;
	tc_att1			= L_tc.xy;
	return	L_dynamic_color*L_scale*saturate(calc_fogging(w_pos));
}
float3	calc_sun				(float3 norm_w)	{ return L_sun_color*max(dot(norm_w,-L_sun_dir_w),0.0); }
float3	calc_model_hemi			(float3 norm_w)	{ return (norm_w.y*0.5+0.5)*L_dynamic_props.w*L_hemi_color.rgb; }
float3	calc_model_lq_lighting	(float3 norm_w)	{ return calc_model_hemi(norm_w) + L_ambient.rgb + L_dynamic_props.xyz*calc_sun(norm_w); }
float4	calc_model_lmap			(float3 pos_w)
{
	float3	pos_wc	= clamp(pos_w, m_plmap_clamp[0].xyz, m_plmap_clamp[1].xyz);
	float4	plmap	= mul(m_plmap_xform, float4(pos_wc,1.0));
	return	plmap.xyww;
}

float3	v_hemi		(float3 n)			{ return L_hemi_color.rgb*(0.5+0.5*n.y); }
float3	v_hemi_wrap	(float3 n, float w)	{ return L_hemi_color.rgb*(w+(1.0-w)*n.y); }
float3	v_sun		(float3 n)			{ return L_sun_color*max(0.0,dot(n,-L_sun_dir_w)); }
float3	v_sun_wrap	(float3 n, float w)	{ return L_sun_color*(w+(1.0-w)*dot(n,-L_sun_dir_w)); }

#endif
