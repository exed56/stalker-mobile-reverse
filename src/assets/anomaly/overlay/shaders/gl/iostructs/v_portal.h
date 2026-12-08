
#ifndef XR_GLES_310
out gl_PerVertex { vec4 gl_Position; };
#endif

struct	v_vert
{
	float4 	pos	; // POSITION;	// (float,float,float,1)
	float4	color	; // COLOR0;	// (r,g,b,dir-occlusion)
};
struct 	v2p
{
	float4 c	; // COLOR0;
	float  fog	; // FOG;
	float4 hpos	; // SV_Position;
};

layout(location = POSITION)		in float4	v_portal_pos	; // POSITION;	// (float,float,float,1)
layout(location = COLOR0)		in float4	v_portal_color	; // COLOR0;	// (r,g,b,dir-occlusion)

layout(location = COLOR0) 		out float4	v2p_portal_c	; // COLOR0;
layout(location = FOG) 			out float4	v2p_portal_fog	; // FOG;

v2p _main ( v_vert I );

layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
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
	xr_pad_8 = vec4(0.0);
	xr_pad_9 = vec4(0.0);
	xr_pad_10 = vec4(0.0);
	xr_pad_11 = vec4(0.0);
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
	v_vert		I;
	I.pos		= v_portal_pos;
	I.color		= v_portal_color;

	v2p O 		= _main (I);

	v2p_portal_c = O.c;
	v2p_portal_fog = xr_v4(O.fog);
	gl_Position = O.hpos;
}
