#include "common.h"
#include "iostructs\v_sky.h"

v2p _main (vi v)
{
	v2p		o;

	float3 wdir		= mul		(m_W, float4(v.p.xyz, 0.0));
	float3 vdir		= mul		(m_V, float4(wdir, 0.0));
	o.hpos			= mul		(m_P, float4(vdir, 1.0));
	o.hpos.z		= o.hpos.w;
	o.tc0			= v.tc0;                        					// copy tc
	o.tc1			= v.tc1;                        					// copy tc

#ifdef USE_VTF
	float scale		= texelFetch	(s_tonemap, int2(0,0), 0).x;
	o.c			= float4	(v.c.rgb*(scale*2.0), v.c.a);				// copy color, pre-scale by tonemap
#else // USE_VTF
	o.c			= v.c;									// copy color, low precision
#endif // USE_VTF

	return	o;
}