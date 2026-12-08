layout(location = POSITION)	in float4	a_P;
layout(location = NORMAL)	in float4	a_N;
layout(location = TEXCOORD0)	in float4	a_misc;

uniform float3x4	m_xform;
uniform float4		consts;
uniform float4		wave;
uniform float4		wind;
uniform float4		c_bias;
uniform float4		c_scale;
uniform float2		c_sun;

struct tree_v
{
	float4	pos;
	float3	N;
	float	L_base;
	float2	tc;
};

tree_v tree_vertex(bool waving)
{
	tree_v	o;
	float4	nc		= unpack_D3DCOLOR(a_N);
	float3	pos		= mul(m_xform, a_P);
	float	base	= m_xform[3][1];
	float	dp		= calc_cyclic(wave.w+dot(pos,wave.xyz));
	float	H		= pos.y - base;
	float	frac	= a_misc.z*consts.x;
	float	inten	= H * dp;
	float2	result	= calc_xz_wave(wind.xz*inten, frac);
	o.pos			= waving ? float4(pos.x+result.x, pos.y, pos.z+result.y, 1.0) : float4(pos,1.0);
	o.N				= mul(m_xform, unpack_normal(nc));
	o.L_base		= nc.w;
	o.tc			= (a_misc * consts).xy;
	return o;
}

float3 tree_light(tree_v t, bool ambient)
{
	float4	L_unpack	= c_scale*t.L_base+c_bias;
	float3	L_hemi		= v_hemi_wrap(t.N,0.75)*L_unpack.w;
	float3	L_sun		= v_sun(t.N)*(t.L_base*c_sun.x+c_sun.y);
	float3	L_final		= L_unpack.xyz + L_hemi + L_sun;
	if (ambient)
		L_final += (L_ambient.rgb*2.0);
	return	L_final;
}
