
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

struct 		vv
{
	float4	P		; // POSITION;
	float2	tc		; // TEXCOORD0;
	float4	c		; // COLOR0;
};

struct 		v2p_particle
{
	float4 		color	; // COLOR0;
	v2p_flat	base;
};

layout(location = POSITION)		in float4	v_particle_P	; // POSITION;
layout(location = TEXCOORD0)	in float2	v_particle_tc	; // TEXCOORD0;
layout(location = COLOR)		in float4	v_particle_c	; // COLOR; 

layout(location = COLOR0) 		out float4	v2p_particle_color; // COLOR0;
#if defined(USE_R2_STATIC_SUN) && !defined(USE_LM_HEMI)
layout(location = TEXCOORD0) 	out float4	v2p_flat_tcdh	; // TEXCOORD0;	// Texture coordinates,         w=sun_occlusion
#else
layout(location = TEXCOORD0) 	out float4	v2p_flat_tcdh	; // TEXCOORD0;	// Texture coordinates
#endif
layout(location = TEXCOORD1) 	out float4	v2p_flat_position; // TEXCOORD1;	// position + hemi
layout(location = TEXCOORD2) 	out float4	v2p_flat_N		; // TEXCOORD2;	// Eye-space normal        (for lighting)
#ifdef USE_TDETAIL
layout(location = TEXCOORD3) 	out float4	v2p_flat_tcdbump; // TEXCOORD3;	// d-bump
#endif
#ifdef USE_LM_HEMI
layout(location = TEXCOORD4) 	out float4	v2p_flat_lmh	; // TEXCOORD4;	// lm-hemi
#endif

v2p_particle _main ( vv I );

layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
layout(location = 7) out float4 xr_pad_7;
layout(location = 13) out float4 xr_pad_13;
layout(location = 14) out float4 xr_pad_14;
layout(location = 15) out float4 xr_pad_15;

void main()
{
	xr_pad_1 = vec4(0.0);
	xr_pad_3 = vec4(0.0);
	xr_pad_7 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
	vv		I;
	I.P		= v_particle_P;
	I.tc	= v_particle_tc;
	I.c 	= v_particle_c;

	v2p_particle O = _main (I);

	v2p_particle_color = O.color;
	v2p_flat_tcdh = xr_v4(O.base.tcdh);
	v2p_flat_position = O.base.position;
	v2p_flat_N	= xr_v4(O.base.N);
#ifdef USE_TDETAIL
	v2p_flat_tcdbump = xr_v4(O.base.tcdbump);
#endif
#ifdef USE_LM_HEMI
	v2p_flat_lmh = xr_v4(O.base.lmh);
#endif
	gl_Position = O.base.hpos;
}
