
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

layout(location = POSITIONT)	in float4	v_TL2uv_P		; // POSITIONT;
layout(location = TEXCOORD0)	in float2	v_TL2uv_Tex0	; // TEXCOORD0;
layout(location = TEXCOORD1)	in float2	v_TL2uv_Tex1	; // TEXCOORD1;
layout(location = COLOR)		in float4	v_TL2uv_Color	; // COLOR; 

layout(location = TEXCOORD0) 	out float4 	v2p_TL2uv_Tex0	; // TEXCOORD0;
layout(location = TEXCOORD1) 	out float4	v2p_TL2uv_Tex1	; // TEXCOORD1;
layout(location = COLOR)	 	out float4	v2p_TL2uv_Color	; // COLOR;

v2p_TL2uv _main ( v_TL2uv I );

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
	xr_pad_1 = vec4(0.0);
	xr_pad_3 = vec4(0.0);
	xr_pad_7 = vec4(0.0);
	xr_pad_10 = vec4(0.0);
	xr_pad_11 = vec4(0.0);
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
	v_TL2uv		I;
	I.P			= v_TL2uv_P;
	I.Tex0		= v_TL2uv_Tex0;
	I.Tex1		= v_TL2uv_Tex1;
	I.Color 	= v_TL2uv_Color;

	v2p_TL2uv O 	= _main (I);

	v2p_TL2uv_Tex0 = xr_v4(O.Tex0);
	v2p_TL2uv_Tex1 = xr_v4(O.Tex1);
	v2p_TL2uv_Color = O.Color;
	gl_Position = O.HPos;
}
