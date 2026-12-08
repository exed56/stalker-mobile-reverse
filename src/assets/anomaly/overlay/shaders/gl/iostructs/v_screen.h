
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

struct v2p_screen
{
	float2	tc0	;
	float4	HPos	;
};

struct p_screen
{
	float4	hpos	;
	float2	tc0	;
};

layout(location = POSITIONT)	in float4	v2p_screen_HPos	;
layout(location = TEXCOORD0)	in float2	v2p_screen_tc0	;

layout(location = TEXCOORD0)	out float4	p_screen_tc0	;

p_screen _main ( v2p_screen I );

layout(location = 0) out float4 xr_pad_0;
layout(location = 1) out float4 xr_pad_1;
layout(location = 2) out float4 xr_pad_2;
layout(location = 3) out float4 xr_pad_3;
layout(location = 7) out float4 xr_pad_7;
layout(location = 9) out float4 xr_pad_9;
layout(location = 10) out float4 xr_pad_10;
layout(location = 11) out float4 xr_pad_11;
layout(location = 12) out float4 xr_pad_12;
layout(location = 13) out float4 xr_pad_13;
layout(location = 14) out float4 xr_pad_14;

void main()
{
	xr_pad_0 = vec4(0.0);
	xr_pad_1 = vec4(0.0);
	xr_pad_2 = vec4(0.0);
	xr_pad_3 = vec4(0.0);
	xr_pad_7 = vec4(0.0);
	xr_pad_9 = vec4(0.0);
	xr_pad_10 = vec4(0.0);
	xr_pad_11 = vec4(0.0);
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	v2p_screen	I;
	I.HPos		= v2p_screen_HPos;
	I.tc0		= v2p_screen_tc0;

	p_screen O	= _main (I);

	p_screen_tc0	= xr_v4(O.tc0);
	gl_Position	= O.hpos;
}
