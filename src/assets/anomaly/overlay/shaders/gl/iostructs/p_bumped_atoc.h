
layout(location = 0) out vec4 SV_Target;

#if defined(USE_R2_STATIC_SUN) && !defined(USE_LM_HEMI)
layout(location = TEXCOORD0)	in float4	xr_in_p_bumped_tcdh	; // TEXCOORD0;	// Texture coordinates,         w=sun_occlusion
#define p_bumped_tcdh (xr_in_p_bumped_tcdh)
#else
layout(location = TEXCOORD0)	in float4	xr_in_p_bumped_tcdh	; // TEXCOORD0;	// Texture coordinates
#define p_bumped_tcdh (xr_in_p_bumped_tcdh.xy)
#endif
layout(location = TEXCOORD1)	in float4	p_bumped_position; // TEXCOORD1;	// position + hemi
layout(location = TEXCOORD2)	in float4	xr_in_p_bumped_M1		; // TEXCOORD2;	// nmap 2 eye - 1
#define p_bumped_M1 (xr_in_p_bumped_M1.xyz)
layout(location = TEXCOORD3)	in float4	xr_in_p_bumped_M2		; // TEXCOORD3;	// nmap 2 eye - 2
#define p_bumped_M2 (xr_in_p_bumped_M2.xyz)
layout(location = TEXCOORD4)	in float4	xr_in_p_bumped_M3		; // TEXCOORD4;	// nmap 2 eye - 3
#define p_bumped_M3 (xr_in_p_bumped_M3.xyz)
#ifdef USE_TDETAIL
layout(location = TEXCOORD5)	in float4	xr_in_p_bumped_tcdbump; // TEXCOORD5;	// d-bump
#define p_bumped_tcdbump (xr_in_p_bumped_tcdbump.xy)
#endif
#ifdef USE_LM_HEMI
layout(location = TEXCOORD6)	in float4	xr_in_p_bumped_lmh	; // TEXCOORD6;	// lm-hemi
#define p_bumped_lmh (xr_in_p_bumped_lmh.xy)
#endif

float4 	_main	( p_bumped I );

void main()
{
	p_bumped	I;
	I.tcdh		= p_bumped_tcdh;
	I.position 	= p_bumped_position;
	I.M1		= p_bumped_M1;
	I.M2	 	= p_bumped_M2;
	I.M3		= p_bumped_M3;
#ifdef USE_TDETAIL
	I.tcdbump 	= p_bumped_tcdbump;
#endif
#ifdef USE_LM_HEMI
	I.lmh		= p_bumped_lmh;
#endif

	SV_Target	= _main	( I );
}
