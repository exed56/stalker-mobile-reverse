
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

struct v2p
{
	float2 tc0	; // TEXCOORD0;		// base
	float3 tc1	; // TEXCOORD1;		// environment
	float3 c0	; // COLOR0;		// color
	float  fog	; // FOG;
	float4 hpos	; // SV_Position;
};

layout(location = POSITION)		in float4	v_model_P		; // POSITION;		// (float,float,float,1)
#ifdef	SKIN_0
layout(location = NORMAL)		in float3	v_model_N		; // NORMAL;		// (nx,ny,nz)
#else
layout(location = NORMAL)		in float4	v_model_N		; // NORMAL;		// (nx,ny,nz,index)
#endif
#if defined(SKIN_3) || defined(SKIN_4)
layout(location = TANGENT)		in float4	v_model_T		; // TANGENT;		// (nx,ny,nz,weight0)
layout(location = BINORMAL)		in float4	v_model_B		; // BINORMAL;		// (nx,ny,nz,weight1)
#else
layout(location = TANGENT)		in float3	v_model_T		; // TANGENT;		// (nx,ny,nz)
layout(location = BINORMAL)		in float3	v_model_B		; // BINORMAL;		// (nx,ny,nz)
#endif
#if defined(SKIN_2) || defined(SKIN_3)
layout(location = TEXCOORD0)		in float4	v_model_tc		; // TEXCOORD0;	// (u,v)
#else
layout(location = TEXCOORD0)		in float2	v_model_tc		; // TEXCOORD0;	// (u,v)
#endif
#ifdef	SKIN_4
layout(location = TEXCOORD1)		in float4	v_model_ind		; // (x=m-index0, y=m-index1, z=m-index2, w=m-index3)
#endif


layout(location = TEXCOORD0)		out float4	v2p_model_tc0		; // TEXCOORD0;		// base
layout(location = TEXCOORD1)		out float4	v2p_model_tc1		; // TEXCOORD1;		// environment
layout(location=COLOR0) out float4 v2p_model_c0;
layout(location = FOG) 			out float4	v2p_model_fog		; // FOG;

v2p _main ( v_model v );

layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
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
	xr_pad_10 = vec4(0.0);
	xr_pad_11 = vec4(0.0);
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
#ifdef 	SKIN_NONE
	v_model I;
#endif
#ifdef 	SKIN_0
	v_model_skinned_0 I;
#endif
#ifdef	SKIN_1
	v_model_skinned_1 I;
#endif
#ifdef	SKIN_2
	v_model_skinned_2 I;
#endif
#ifdef	SKIN_3
	v_model_skinned_3 I;
#endif
#ifdef	SKIN_4
	v_model_skinned_4 I;
	I.ind		= v_model_ind;
#endif

	I.P		= v_model_P;
#ifdef SKIN_NONE
	I.N		= v_model_N.xyz;
#else
	I.N		= v_model_N;
#endif
	I.T		= v_model_T;
	I.B		= v_model_B;
	I.tc		= v_model_tc;

	v2p O;
#ifdef 	SKIN_NONE
	O		= _main(I);
#endif
#ifdef 	SKIN_0
	O		= _main(skinning_0(I));
#endif
#ifdef	SKIN_1
	O		= _main(skinning_1(I));
#endif
#ifdef	SKIN_2
	O		= _main(skinning_2(I));
#endif
#ifdef	SKIN_3
	O		= _main(skinning_3(I));
#endif
#ifdef	SKIN_4
	O		= _main(skinning_4(I));
#endif

	v2p_model_tc0	= xr_v4(O.tc0);
	v2p_model_tc1	= xr_v4(O.tc1);
	v2p_model_c0	= xr_v4(O.c0);
	v2p_model_fog	= xr_v4(O.fog);
	gl_Position	= O.hpos;
}
