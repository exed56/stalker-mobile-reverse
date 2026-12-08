
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

layout(location = POSITION)		in float4	v_tree_P		; // POSITION;		// (float,float,float,1)
layout(location = NORMAL)		in float4	v_tree_Nh		; // NORMAL;		// (nx,ny,nz)
layout(location = TANGENT)		in float3	v_tree_T		; // TANGENT;		// tangent
layout(location = BINORMAL)		in float3	v_tree_B		; // BINORMAL;		// binormal
layout(location = TEXCOORD0)	in float4	v_tree_tc		; // TEXCOORD0;	// (u,v,frac,???)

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

v2p_flat _main (v_tree I);

layout(location = 0) out float4 xr_pad_0;
layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
layout(location = 7) out float4 xr_pad_7;
layout(location = 13) out float4 xr_pad_13;
layout(location = 14) out float4 xr_pad_14;
layout(location = 15) out float4 xr_pad_15;

void main()
{
	xr_pad_0 = vec4(0.0);
	xr_pad_1 = vec4(0.0);
	xr_pad_3 = vec4(0.0);
	xr_pad_7 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
	v_tree		I;
	I.P			= v_tree_P;
	I.Nh		= v_tree_Nh;
	I.T			= v_tree_T;
	I.B			= v_tree_B;
	I.tc		= v_tree_tc;

	v2p_flat O	= _main (I);

	v2p_flat_tcdh = xr_v4(O.tcdh);
	v2p_flat_position = O.position;
	v2p_flat_N	= xr_v4(O.N);
#ifdef USE_TDETAIL
	v2p_flat_tcdbump = xr_v4(O.tcdbump);
#endif
#ifdef USE_LM_HEMI
	v2p_flat_lmh = xr_v4(O.lmh);
#endif
	gl_Position = O.hpos;
}
