
layout(location = 0) out vec4 SV_Target;

layout(location = TEXCOORD0)	in float4 	xr_in_p_postpr_Tex0	; // TEXCOORD0;	// base1 (duality)	
#define p_postpr_Tex0 (xr_in_p_postpr_Tex0.xy)
layout(location = TEXCOORD1)	in float4	xr_in_p_postpr_Tex1	; // TEXCOORD1;	// base2 (duality)
#define p_postpr_Tex1 (xr_in_p_postpr_Tex1.xy)
layout(location = TEXCOORD2)	in float4	xr_in_p_postpr_Tex2	; // TEXCOORD2;	// base  (noise)
#define p_postpr_Tex2 (xr_in_p_postpr_Tex2.xy)
layout(location = COLOR0)		in float4	p_postpr_Color	; // COLOR0;		// multiplier, color.w = noise_amount
layout(location = COLOR1)		in float4	p_postpr_Gray	; // COLOR1;		// (.3,.3,.3.,amount)

float4 _main ( p_postpr I );

void main()
{
	p_postpr	I;
	I.Tex0		= p_postpr_Tex0;
	I.Tex1		= p_postpr_Tex1;
	I.Tex2		= p_postpr_Tex2;
	I.Color 	= p_postpr_Color;
	I.Gray 		= p_postpr_Gray;

	SV_Target	= _main (I);
}
