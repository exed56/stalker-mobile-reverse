layout(location = POSITION)	in float4	a_P;
layout(location = TEXCOORD0)	in float4	a_misc;

#ifndef DETAIL_BATCH
#define DETAIL_BATCH 32
#endif
uniform float4	consts;
uniform float4	wave;
uniform float4	dir2D;
uniform float4	array[DETAIL_BATCH*4];
