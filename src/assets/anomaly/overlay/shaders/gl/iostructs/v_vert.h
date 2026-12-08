
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

struct v2p
{
	float4 hpos	; // SV_Position;
	float2 Tex0	; // TEXCOORD0;
	float3 c0	; // COLOR0;		// c0=all lighting
	float  fog	; // FOG;
};

layout(location = POSITION)		in float4	v_static_color_P	; // POSITION;		// (float,float,float,1)
layout(location = NORMAL)		in float4	v_static_color_N	; // NORMAL;		// (nx,ny,nz,hemi occlusion)
layout(location = TANGENT)		in float4	v_static_color_T	; // TANGENT;		// tangent
layout(location = BINORMAL)		in float4	v_static_color_B	; // BINORMAL;		// binormal
layout(location = TEXCOORD0)		in float2	v_static_color_tc	; // TEXCOORD0;		// (u,v)
#ifdef USE_LM_HEMI
layout(location = TEXCOORD1)		in float2	v_static_color_lmh	; // TEXCOORD1;		// (lmu,lmv)
#endif
layout(location = COLOR0)		in float4	v_static_color_c	; // COLOR0;		// (r,g,b,dir-occlusion)


layout(location = TEXCOORD0) 		out float4	v2p_vert_tc		; // TEXCOORD0;
layout(location = COLOR0) 		out float4	v2p_vert_c		; // COLOR0;		// c0=all lighting
layout(location = FOG) 			out float4	v2p_vert_fog		; // FOG;

v2p _main ( v_static_color I );

layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
layout(location = 9) out float4 xr_pad_9;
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
	xr_pad_9 = vec4(0.0);
	xr_pad_10 = vec4(0.0);
	xr_pad_11 = vec4(0.0);
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
	v_static_color	I;
	I.P		= v_static_color_P;
	I.Nh		= v_static_color_N;
	I.T		= v_static_color_T;
	I.B		= v_static_color_B;
	I.tc		= v_static_color_tc;
#ifdef USE_LM_HEMI
	I.lmh		= v_static_color_lmh;
#endif
	I.color		= v_static_color_c;

	v2p O 		= _main (I);

	v2p_vert_tc	= xr_v4(O.Tex0);
	v2p_vert_c	= xr_v4(O.c0);
	v2p_vert_fog	= xr_v4(O.fog);
	gl_Position	= O.hpos;
}
