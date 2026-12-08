
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

struct 	vi
{
	float4	p		; // POSITION;
	float4	dir		; // COLOR0;	// dir0,dir1(w<->z)
	float4	color	; // COLOR1;	// rgb. intensity
};

struct 	vf
{
	float4	color	; // COLOR0;	// rgb. intensity, for SM3 - tonemap-prescaled, HI-res
  	float2	tc0		; // TEXCOORD0;
  	float2	tc1		; // TEXCOORD1;
	float4 	hpos	; // SV_Position;
};

layout(location = POSITION)		in float4	v_clouds_p		; // POSITION;
layout(location = COLOR0)		in float4	v_clouds_dir	; // COLOR0;	// dir0,dir1(w<->z)
layout(location = COLOR1)		in float4	v_clouds_color	; // COLOR1;	// rgb. intensity

layout(location = COLOR0) 		out float4	v2p_clouds_color	; // COLOR0;	// rgb. intensity, for SM3 - tonemap-prescaled, HI-res
layout(location = TEXCOORD0) 	out float4	v2p_clouds_tc0		; // TEXCOORD0;
layout(location = TEXCOORD1) 	out float4	v2p_clouds_tc1		; // TEXCOORD1;

vf _main (vi v);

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
	vi		I;
	I.p		= v_clouds_p;
	I.dir	= v_clouds_dir;
	I.color = v_clouds_color;

	vf O 	= _main (I);

	v2p_clouds_color = O.color;
	v2p_clouds_tc0 = xr_v4(O.tc0);
	v2p_clouds_tc1 = xr_v4(O.tc1);
	gl_Position 	= O.hpos;
}
