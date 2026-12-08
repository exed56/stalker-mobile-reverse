// Луч лазерного целеуказателя BaS (вершинный). Затухание по углу к взгляду: |dot(взгляд, нормаль)|.
// Выход тот же, что у model_def_lplanes: tc0 и c0 (альфа = затухание) — к нему подходит iostructs\p_lplanes.h.
#include "common.h"
#include "skin.h"
#include "iostructs\v_model_def_lplanes.h"

v2p _main (v_model v)
{
	v2p	o;
	o.hpos	= mul(m_WVP, v.P);
	o.tc0	= v.tc.xy;

	float3	view_dir	= normalize(mul(m_WV, v.P));
	float3	view_norm	= normalize(mul(m_WV, v.N));
	o.c0	= float4(abs(dot(view_dir, view_norm)));
	return o;
}
