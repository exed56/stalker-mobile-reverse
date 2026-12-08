
layout(location = 0) out vec4 SV_Target;

struct v2p
{
	float2  tc0	; // TEXCOORD0;		// base
	float3  tc1	; // TEXCOORD1;		// environment
	float3  c0	; // COLOR0;		// sun
	float   fog	; // FOG;
};

layout(location = TEXCOORD0) 		in float4	xr_in_v2p_model_tc0		; // TEXCOORD0;
#define v2p_model_tc0 (xr_in_v2p_model_tc0.xy)
layout(location = TEXCOORD1) 		in float4	xr_in_v2p_model_tc1		; // TEXCOORD1;
#define v2p_model_tc1 (xr_in_v2p_model_tc1.xyz)
layout(location = COLOR0) 		in float4	xr_in_v2p_model_c0		; // COLOR0;		
#define v2p_model_c0 (xr_in_v2p_model_c0.xyz)
layout(location = FOG) 			in float4	xr_in_v2p_model_fog		; // FOG;
#define v2p_model_fog (xr_in_v2p_model_fog.x)

float4 _main ( v2p I );

void main()
{
	v2p		I;
	I.tc0		= v2p_model_tc0;
	I.tc1		= v2p_model_tc1;
	I.c0		= v2p_model_c0;
	I.fog		= v2p_model_fog;

	SV_Target	= _main (I);
}
