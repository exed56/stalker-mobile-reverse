
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

struct vv
{
	float4 P	; // POSITION;
	float2 tc	; // TEXCOORD0;
	float4 c	; // COLOR0;
};

struct v2p
{
	float2 tc	; // TEXCOORD0;
	float4 c	; // COLOR0;

//	Igor: for additional depth dest
#ifdef	USE_SOFT_PARTICLES
	float4 tctexgen	; // TEXCOORD1;
#endif	//	USE_SOFT_PARTICLES

	float4 hpos	; // SV_Position;
};

layout(location = POSITION)		in float4	v_particle_P	; // POSITION;
layout(location = TEXCOORD0)	in float2	v_particle_tc	; // TEXCOORD0;
layout(location = COLOR)		in float4	v_particle_c	; // COLOR; 

layout(location = TEXCOORD0) 	out float4	v2p_particle_tc	; // TEXCOORD0;
layout(location = COLOR0) 		out float4	v2p_particle_c	; // COLOR0;
#ifdef	USE_SOFT_PARTICLES
layout(location = TEXCOORD1) 	out float4	v2p_particle_tctexgen; // TEXCOORD1;
#endif	//	USE_SOFT_PARTICLES

v2p _main ( vv I );

layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
layout(location = FOG) out float4 v2p_particle_fogness;
layout(location = 10) out float4 xr_pad_10;
layout(location = 11) out float4 xr_pad_11;
layout(location = 12) out float4 xr_pad_12;
layout(location = 13) out float4 xr_pad_13;
layout(location = 14) out float4 xr_pad_14;
layout(location = 15) out float4 xr_pad_15;

void main()
{
	xr_pad_1 = vec4(0.0);
	xr_pad_3 = vec4(0.0);
	v2p_particle_fogness = xr_v4(1.0 - saturate(calc_fogging(v_particle_P)));
	xr_pad_10 = vec4(0.0);
	xr_pad_11 = vec4(0.0);
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
	vv		I;
	I.P		= v_particle_P;
	I.tc	= v_particle_tc;
	I.c 	= v_particle_c;

	v2p O 	= _main (I);

	v2p_particle_tc = xr_v4(O.tc);
	v2p_particle_c = O.c;
#ifdef	USE_SOFT_PARTICLES
	v2p_particle_tctexgen = O.tctexgen;
#endif
	gl_Position = O.hpos;
}
