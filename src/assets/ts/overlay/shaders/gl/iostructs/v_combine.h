
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

struct 	_in        	
{
	float4	P	; // POSITIONT;	// xy=pos, zw=tc0
	float2	tcJ	; // TEXCOORD0;	// jitter coords
};

struct 	v2p
{
#ifdef USE_VTF
	float4	tc0	; // TEXCOORD0;	// tc.xy, tc.w = tonemap scale
#else // USE_VTF
	float2	tc0	; // TEXCOORD0;	// tc.xy
#endif // USE_VTF
	float2	tcJ	; // TEXCOORD1;	// jitter coords
	float4	hpos	; // SV_Position;
};

layout(location = POSITIONT)	in float4	v_combine_P	; // POSITIONT;	// xy=pos, zw=tc0
layout(location = TEXCOORD0)	in float2	v_combine_tcJ	; // TEXCOORD0;	// jitter coords

#ifdef USE_VTF
layout(location = TEXCOORD0) 	out float4	v2p_combine_tc0	; // TEXCOORD0;	// tc.xy, tc.w = tonemap scale
#else // USE_VTF
layout(location = TEXCOORD0) 	out float4	v2p_combine_tc0	; // TEXCOORD0;	// tc.xy
#endif // USE_VTF
layout(location = TEXCOORD1) 	out float4	v2p_combine_tcJ	; // TEXCOORD1;	// jitter coords

v2p _main (_in v);

layout(location = 0) out float4 xr_pad_0;
layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
layout(location = 7) out float4 xr_pad_7;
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
	xr_pad_10 = vec4(0.0);
	xr_pad_11 = vec4(0.0);
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
	_in		I;
	I.P		= v_combine_P;
	I.tcJ		= v_combine_tcJ;

	v2p O		= _main (I);

	v2p_combine_tc0	= xr_v4(O.tc0);
	v2p_combine_tcJ	= xr_v4(O.tcJ);
	gl_Position	= O.hpos;
}
