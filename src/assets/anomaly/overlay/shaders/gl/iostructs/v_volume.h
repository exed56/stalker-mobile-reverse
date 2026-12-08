
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

layout(location = POSITION)		in float4	v_volume_P;

layout(location = TEXCOORD0)	out float4 	v2p_volume_tc	; // TEXCOORD0;
#ifdef 	USE_SJITTER
layout(location = TEXCOORD1)	out float4 	v2p_volume_tcJ	; // TEXCOORD1;
#endif

v2p_volume _main ( float4 P );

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
	v2p_volume O	= _main ( v_volume_P );
	v2p_volume_tc	= O.tc;
#ifdef 	USE_SJITTER
	v2p_volume_tcJ	= O.tcJ;
#endif
	gl_Position		= O.hpos;
}
