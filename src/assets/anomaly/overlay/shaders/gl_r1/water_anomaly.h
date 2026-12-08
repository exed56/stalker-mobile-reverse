#include "common.h"
#include "r1_ps.h"

uniform sampler2D	s_nmap;
uniform samplerCube	s_env0;
uniform samplerCube	s_env1;

float3 specular_phong(float3 pnt, float3 normal, float3 light_direction)
{
	return L_sun_color.rgb * pow(abs(dot(normalize(pnt + light_direction), normal)), 256.0);
}

void main()
{
	float4	base	= tex2D(s_base,v_t0.xy);
	float3	n0	= tex2D(s_nmap,v_t0.zw).rgb;
	float3	n1	= tex2D(s_nmap,v_t1.xy).rgb;
	float3	Navg	= n0 + n1 - 1.0;
	float3	Nw	= normalize(mul(float3x3(v_t2.xyz,v_t3.xyz,v_t4.xyz), Navg));
	float3	v2point	= normalize(v_c1.xyz);
	float3	vreflect	= reflect(v2point, Nw);
	vreflect.y	= vreflect.y*2.0-1.0;
	float3	env0	= texCUBE(s_env0, vreflect).rgb;
	float3	env1	= texCUBE(s_env1, vreflect).rgb;
	float3	env	= lerp(env0, env1, L_ambient.w);
	env	*= env*2.0;
	float	fresnel	= saturate(dot(vreflect, v2point));
	float	power	= pow(fresnel, 9.0);
	float	amount	= 0.15 + 0.20*power;
	float3	c_reflection	= env*amount;
#ifdef NEED_REFLECTIONS
	float3	final	= lerp(c_reflection, base.rgb, base.a);
#else
	float3	final	= base.rgb;
#endif
#ifdef NEED_SPECULARS
	final	+= specular_phong(v2point, Nw, L_sun_dir_w)*2.0;
#endif
	final	*= v_c0.rgb*2.0;
	SV_Target	= r1_out(float4(final, 0.75));
}
