// Сумка еды BaS: преломление (пара с particle_distort.ps). Как model_distort4glass:
// затухание 0,9·|dot(взгляд, нормаль)| во всех четырёх каналах цвета.
#include "common.h"
#include "skin.h"
#include "iostructs\v_model_distort.h"

vf _main (v_model v)
{
	vf	o;
	o.hpos	= mul(m_WVP, v.P);
	o.tc0	= v.tc.xy;

	float3	view_dir	= normalize(mul(m_WV, v.P));
	float3	view_norm	= normalize(mul(m_WV, v.N));
	o.c0	= float4(0.9 * abs(dot(view_dir, view_norm)));
	return o;
}
