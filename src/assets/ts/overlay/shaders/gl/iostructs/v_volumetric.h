
#ifndef XR_GLES_310
out gl_PerVertex
{
	vec4 gl_Position;
#ifdef USE_CLIP_DISTANCE
	float gl_ClipDistance[6];
#endif
};
#endif
#if defined(XR_GLES_310) && defined(USE_CLIP_DISTANCE)
out float gl_ClipDistance[6];
#endif

struct v2p
{
	float3 	lightToPos	; // TEXCOORD0;		// light center to plane vector
	float3 	vPos		; // TEXCOORD1;		// position in camera space
	float 	fDensity	; // TEXCOORD2;		// plane density alon Z axis
//	float2	tNoise 		; // TEXCOORD3;		// projective noise
	float3	clip0		; // SV_ClipDistance0;
	float3	clip1		; // SV_ClipDistance1;
	float4 	hpos		; // SV_Position;
};

layout(location = POSITION)		in float3	v_volumetric_P;

layout(location = TEXCOORD0)	out float4 	v2p_lightToPos	; // TEXCOORD0;		// light center to plane vector
layout(location = TEXCOORD1)	out float4 	v2p_vPos		; // TEXCOORD1;		// position in camera space
layout(location = TEXCOORD2)	out float4 	v2p_fDensity	; // TEXCOORD2;		// plane density alon Z axis
//layout(location = TEXCOORD3)	out float2	v2p_tNoise 		; // TEXCOORD3;		// projective noise

v2p _main ( float3 P );

layout(location = 0) out float4 xr_pad_0;
layout(location = 1) out float4 xr_pad_1;
layout(location = 3) out float4 xr_pad_3;
layout(location = 7) out float4 xr_pad_7;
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
	xr_pad_12 = vec4(0.0);
	xr_pad_13 = vec4(0.0);
	xr_pad_14 = vec4(0.0);
	xr_pad_15 = vec4(0.0);
	v2p O	= _main ( v_volumetric_P );
	v2p_lightToPos	= xr_v4(O.lightToPos);
	v2p_vPos		= xr_v4(O.vPos);
	v2p_fDensity	= xr_v4(O.fDensity);
//	v2p_tNoise		= O.tNoise;
	gl_Position		= O.hpos;
#ifdef USE_CLIP_DISTANCE
	gl_ClipDistance[0] = O.clip0.x;
	gl_ClipDistance[1] = O.clip0.y;
	gl_ClipDistance[2] = O.clip0.z;
	gl_ClipDistance[3] = O.clip1.x;
	gl_ClipDistance[4] = O.clip1.y;
	gl_ClipDistance[5] = O.clip1.z;
#endif
}
