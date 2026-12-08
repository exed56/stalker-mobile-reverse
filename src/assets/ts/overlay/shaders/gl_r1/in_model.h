#include "skin.h"

layout(location = POSITION)		in float4	v_model_P;
#ifdef	SKIN_0
layout(location = NORMAL)		in float3	v_model_N;
#else
layout(location = NORMAL)		in float4	v_model_N;
#endif
#if defined(SKIN_3) || defined(SKIN_4)
layout(location = TANGENT)		in float4	v_model_T;
layout(location = BINORMAL)		in float4	v_model_B;
#else
layout(location = TANGENT)		in float3	v_model_T;
layout(location = BINORMAL)		in float3	v_model_B;
#endif
#if defined(SKIN_2) || defined(SKIN_3)
layout(location = TEXCOORD0)	in float4	v_model_tc;
#else
layout(location = TEXCOORD0)	in float2	v_model_tc;
#endif
#ifdef	SKIN_4
layout(location = TEXCOORD1)	in float4	v_model_ind;
#endif

v_model r1_model()
{
#ifdef	SKIN_NONE
	v_model I;
	I.P = v_model_P;
	I.N = v_model_N.xyz;
	I.T = v_model_T;
	I.B = v_model_B;
	I.tc = v_model_tc;
	return I;
#endif
#ifdef	SKIN_0
	v_model_skinned_0 I;
	I.P = v_model_P; I.N = v_model_N; I.T = v_model_T; I.B = v_model_B; I.tc = v_model_tc;
	return skinning_0(I);
#endif
#ifdef	SKIN_1
	v_model_skinned_1 I;
	I.P = v_model_P; I.N = v_model_N; I.T = v_model_T; I.B = v_model_B; I.tc = v_model_tc;
	return skinning_1(I);
#endif
#ifdef	SKIN_2
	v_model_skinned_2 I;
	I.P = v_model_P; I.N = v_model_N; I.T = v_model_T; I.B = v_model_B; I.tc = v_model_tc;
	return skinning_2(I);
#endif
#ifdef	SKIN_3
	v_model_skinned_3 I;
	I.P = v_model_P; I.N = v_model_N; I.T = v_model_T; I.B = v_model_B; I.tc = v_model_tc;
	return skinning_3(I);
#endif
#ifdef	SKIN_4
	v_model_skinned_4 I;
	I.P = v_model_P; I.N = v_model_N; I.T = v_model_T; I.B = v_model_B; I.tc = v_model_tc; I.ind = v_model_ind;
	return skinning_4(I);
#endif
}
