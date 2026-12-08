
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

struct v_ssss
{
	float4	P	;
	float2	tc0	;
};

struct v2p_ssss
{
	float2	tc0	;
	float4	HPos	;
};

layout(location = POSITIONT)	in float4	v_ssss_P	;
layout(location = TEXCOORD0)	in float2	v_ssss_tc0	;

layout(location = TEXCOORD0)	out float4	v2p_ssss_tc0	;

v2p_ssss _main ( v_ssss I );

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
	v_ssss		I;
	I.P		= v_ssss_P;
	I.tc0		= v_ssss_tc0;

	v2p_ssss O	= _main (I);

	v2p_ssss_tc0	= xr_v4(O.tc0);
	gl_Position	= O.HPos;
}
