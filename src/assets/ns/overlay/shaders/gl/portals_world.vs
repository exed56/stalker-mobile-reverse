#include "common.h"

// «Народная солянка»: вершины порталов мода (portals_world.vs, DX11) для GL — как у частиц плюс мировое положение
out gl_PerVertex { vec4 gl_Position; };

layout(location = POSITION) in float4 v_portals_P;
layout(location = TEXCOORD0) in float2 v_portals_tc;
layout(location = COLOR) in float4 v_portals_c;

layout(location = TEXCOORD0) out float2 v2p_portals_tc;
layout(location = COLOR0) out float4 v2p_portals_c;
layout(location = TEXCOORD2) out float3 v2p_portals_wpos;

void main()
{
	gl_Position = mul(m_WVP, v_portals_P);
	v2p_portals_tc = v_portals_tc;
	v2p_portals_c = unpack_D3DCOLOR(v_portals_c);
	v2p_portals_wpos = v_portals_P.xyz;
}
