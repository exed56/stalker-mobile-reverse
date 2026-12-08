#include "common.h"
#include "r1_vs.h"
#include "in_lit.h"

void main()
{
	r1_vs_begin();
	float4	C	= unpack_D3DCOLOR(a_C);
	float3	P	= a_P.xyz;
	float	d	= length(eye_position-P);
	float	s	= lerp(0.003,0.011,min(d/100.0,1.0));
	P	-= normalize(eye_direction + normalize(P-eye_position)) * s;
	float4	P4	= float4(P,1.0);
	gl_Position	= mul(m_VP, P4);
	v_t0.xy	= a_uv;
	float3	L_final	= (L_ambient.rgb*2.0) + L_hemi_color.rgb*0.5 + L_sun_color*0.25;
	v_c0	= float4(L_final*C.rgb*2.0, saturate(calc_fogging(P4)));
	v_fog.x	= calc_fogging(P4);
	v_t4.x	= C.a;
}
