#include "common.h"
#include "iostructs\p_water.h"

Texture2D	s_nmap;
TextureCube	s_env0;
TextureCube	s_env1;
Texture2D	s_leaves;

#if defined(USE_SOFT_WATER) && defined(NEED_SOFT_WATER)
uniform float3	water_intensity;
#endif

float3 calc_envmap(float3 vreflect)
{
	vreflect.y	= vreflect.y*2.0-1.0;
	float3	env0	= textureLod(s_env0, vreflect, 0.0).rgb;
	float3	env1	= textureLod(s_env1, vreflect, 0.0).rgb;
	return	lerp(env0, env1, L_ambient.w);
}

float3 specular_phong(float3 pnt, float3 normal, float3 light_direction)
{
	return L_sun_color.rgb * pow(abs(dot(normalize(pnt + light_direction), normal)), 256.0);
}

#ifdef GBUFFER_OPTIMIZATION
float4 _main( v2p I, float4 pos2d )
#else
float4 _main( v2p I )
#endif
{
	float4	base	= tex2D(s_base, I.tbase);
	float3	n0	= tex2D(s_nmap, I.tnorm0).xyz;
	float3	n1	= tex2D(s_nmap, I.tnorm1).xyz;
	float3	Navg	= n0 + n1 - 1.0;

	float3	Nw	= mul(float3x3(I.M1, I.M2, I.M3), Navg);
		Nw	= normalize(Nw);
	float3	v2point	= normalize(I.v2point);

	float3	vreflect	= reflect(v2point, Nw);
	float	fresnel	= saturate(dot(vreflect, v2point));
	float	power	= pow(fresnel, 9.0);

	float3	env	= calc_envmap(vreflect);
	float3	final;

#ifdef NEED_TRANSPARENT
	base.rgb	*= I.c0.xyz;
#endif

#ifdef NEED_REFLECTIONS
	final	= lerp(env, base.rgb, base.a);
#else
	final	= base.rgb;
#endif

#ifdef NEED_SPECULARS
	final	+= specular_phong(v2point, Nw, L_sun_dir_w)*4.0;
#endif

	final	*= I.c0.rgb*2.0;

#ifdef NEED_SOFT_WATER
	float	alpha	= 0.55 + 0.25*power;

#ifdef USE_SOFT_WATER
	float2	PosTc	= I.tctexgen.xy/I.tctexgen.z;
#ifdef GBUFFER_OPTIMIZATION
	gbuffer_data gbd = gbuffer_load_data(PosTc, pos2d);
#else
	gbuffer_data gbd = gbuffer_load_data(PosTc);
#endif
	float	waterDepth	= gbd.P.z - I.tctexgen.z;

	float	fog_exp_intens	= -4.0;
	float	fog	= 1.0 - exp(fog_exp_intens*waterDepth);
	float3	Fc	= float3(0.1, 0.1, 0.1) * water_intensity.r;
	final	= lerp(Fc, final, alpha);

	alpha	= min(alpha, saturate(waterDepth));
	alpha	= max(fog, alpha);

#ifdef NEED_FOAM
	float4	leaves	= tex2D(s_leaves, I.tbase);
		leaves.rgb	*= water_intensity.r;
	float	calc_cos	= -dot(I.M3, normalize(v2point));
	float	calc_depth	= saturate(waterDepth*calc_cos);
	float	fLeavesFactor	= smoothstep(0.025, 0.05, calc_depth);
		fLeavesFactor	*= smoothstep(0.1, 0.075, calc_depth);
	final	= lerp(final, leaves.rgb, leaves.a*fLeavesFactor);
	alpha	= lerp(alpha, leaves.a, leaves.a*fLeavesFactor);
#endif
#endif

	final	= lerp(fog_color.rgb, final, I.fog);
	alpha	*= I.fog*I.fog;

	return	float4(final, alpha);
#else
	final	= lerp(fog_color.rgb, final, I.fog);
	return	float4(final, I.fog*I.fog);
#endif
}
