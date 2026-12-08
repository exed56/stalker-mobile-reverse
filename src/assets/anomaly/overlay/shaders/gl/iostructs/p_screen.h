
layout(location = 0) out vec4 SV_Target;

struct p_screen
{
	float4	hpos	;
	float2	tc0	;
};

layout(location = TEXCOORD0)	in float4	xr_in_p_screen_tc0	;
#define p_screen_tc0 (xr_in_p_screen_tc0.xy)

float4 _main ( p_screen I );

void main()
{
	p_screen	I;
	I.hpos		= gl_FragCoord;
	I.tc0		= p_screen_tc0;

	SV_Target	= _main (I);
}
