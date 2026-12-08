
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

layout(location = POSITION)		in float4	v_shadow_P		; // POSITION;		// (float,float,float,1)
#ifdef	USE_AREF
layout(location = TEXCOORD0)	in float4	v_shadow_tc		; // TEXCOORD0;	// (u,v,frac,???)
#endif	//	USE_AREF

#ifdef	USE_AREF
layout(location = TEXCOORD1) 	out float4	v2p_shadow_tc0	; // TEXCOORD1;	// Diffuse map for aref
#endif	//	USE_AREF

#ifdef	USE_AREF
v2p_shadow_direct_aref _main ( v_shadow_direct_aref I );
#else	//	USE_AREF
v2p_shadow_direct _main ( v_shadow_direct I );
#endif	//	USE_AREF

layout(location = 0) out float4 xr_pad_0;
layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
layout(location = 7) out float4 xr_pad_7;
layout(location = 8) out float4 xr_pad_8;
layout(location = 10) out float4 xr_pad_10;
layout(location = 11) out float4 xr_pad_11;
layout(location = 12) out float4 xr_pad_12;
layout(location = 13) out float4 xr_pad_13;
layout(location = 14) out float4 xr_pad_14;
layout(location = 15) out float4 xr_pad_15;

void main()
{
	xr_pad_0 = vec4(0.0);
	xr_pad_1 = vec4(0.0);
	xr_pad_3 = vec4(0.0);
	xr_pad_7 = vec4(0.0);
	xr_pad_8 = vec4(0.0);
	xr_pad_10 = vec4(0.0);
	xr_pad_11 = vec4(0.0);
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
#ifdef	USE_AREF
	v_shadow_direct_aref	I;
	I.tc		= v_shadow_tc;
#else	//	USE_AREF
	v_shadow_direct			I;
#endif	//	USE_AREF
	I.P			= v_shadow_P;

#ifdef	USE_AREF
	v2p_shadow_direct_aref O = _main (I);
	v2p_shadow_tc0 = xr_v4(O.tc0);
#else	//	USE_AREF
	v2p_shadow_direct O = _main (I);
#endif	//	USE_AREF

	gl_Position = O.hpos;
}
