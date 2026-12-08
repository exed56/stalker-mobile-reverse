
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

layout(location = POSITION)		in float4	v_TL0uv_P		; // POSITION;
layout(location = COLOR)		in float4	v_TL0uv_Color	; // COLOR; 

layout(location = COLOR)	 	out float4	v2p_TL0uv_Color	; // COLOR;

v2p_TL0uv _main ( v_TL0uv I );

layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
layout(location = 7) out float4 xr_pad_7;
layout(location = 8) out float4 xr_pad_8;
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
	xr_pad_7 = vec4(0.0);
	xr_pad_8 = vec4(0.0);
	xr_pad_9 = vec4(0.0);
	xr_pad_10 = vec4(0.0);
	xr_pad_11 = vec4(0.0);
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
	v_TL0uv		I;
	I.P			= v_TL0uv_P;
	I.Color 	= v_TL0uv_Color;

	v2p_TL0uv O = _main (I);

	v2p_TL0uv_Color = O.Color;
	gl_Position = O.HPos;
}
