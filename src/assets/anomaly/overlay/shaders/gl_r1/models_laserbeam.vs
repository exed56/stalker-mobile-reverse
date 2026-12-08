// Луч лазерного целеуказателя BaS (статика, вершинный): затухание |dot(взгляд, нормаль)| во всех каналах v_c0.
#include "common.h"
#include "r1_vs.h"
#include "in_model.h"

void main()
{
	r1_vs_begin();
	v_model	v	= r1_model();
	gl_Position	= mul(m_WVP, v.P);
	v_t0.xy	= v.tc.xy;
	float3	view_dir	= normalize(mul(m_WV, v.P));
	float3	view_norm	= normalize(mul(m_WV, v.N));
	v_c0	= float4(abs(dot(view_dir, view_norm)));
}
