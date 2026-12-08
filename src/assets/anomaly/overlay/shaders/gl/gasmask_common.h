#ifndef GASMASK_COMMON_H
#define GASMASK_COMMON_H

#include "anomaly_functions.h"

Texture2D	s_mask_nm_1;
Texture2D	s_mask_nm_2;
Texture2D	s_mask_nm_3;
Texture2D	s_mask_nm_4;
Texture2D	s_mask_nm_5;
Texture2D	s_mask_nm_6;
Texture2D	s_mask_nm_7;
Texture2D	s_mask_nm_8;
Texture2D	s_mask_nm_9;
Texture2D	s_mask_nm_10;

uniform float4	mask_control;
uniform float3	drops_control;
uniform float4	screen_res;

#define GM_DIST_INT	0.05
#define GM_DIFF_INT	0.25
#define GM_VIG_INT	0.5

#define GM_DROPS_TURBSIZE	15.0
#define GM_DROPS_TURBSHIFT	float4(0.35, 1.0, 0.0, 1.0)
#define GM_DROPS_TURBTIME	sin(0.1/3.0)
#define GM_DROPS_TURBCOF	0.33

#define GM_VIS_NUM	16
#define GM_VIS_RADIUS	0.45
#define GM_VIS_INTENSITY	0.5

#endif
