
layout(location = 0) out vec4 SV_Target;

layout(location = TEXCOORD0)	in float4 	xr_in_p_build_Tex0	; // TEXCOORD0;
#define p_build_Tex0 (xr_in_p_build_Tex0.xy)
layout(location = TEXCOORD1)	in float4	xr_in_p_build_Tex1	; // TEXCOORD1;
#define p_build_Tex1 (xr_in_p_build_Tex1.xy)
layout(location = TEXCOORD2)	in float4	xr_in_p_build_Tex2	; // TEXCOORD2;
#define p_build_Tex2 (xr_in_p_build_Tex2.xy)
layout(location = TEXCOORD3)	in float4	xr_in_p_build_Tex3	; // TEXCOORD3;
#define p_build_Tex3 (xr_in_p_build_Tex3.xy)

float4 _main ( p_build I );

void main()
{
	p_build		I;
	I.Tex0		= p_build_Tex0;
	I.Tex1		= p_build_Tex1;
	I.Tex2		= p_build_Tex2;
	I.Tex3		= p_build_Tex3;

	SV_Target	= _main (I);
}
