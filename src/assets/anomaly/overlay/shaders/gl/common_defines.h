#ifndef	common_defines_h_included
#define	common_defines_h_included

//////////////////////////////////////////////////////////////////////////////////////////
// Defines                                		//
#define def_gloss       float(2.0/255.0)
#define def_aref        float(200.0/255.0)
#define def_dbumph      float(0.333)
#define def_virtualh    float(0.05)              // 5cm
#define def_distort     float(0.05)             // we get -0.5 .. 0.5 range, this is -512 .. 512 for 1024, so scale it
#define def_hdr         float(9.0)         		// hight luminance range float(3.0)
#define def_hdr_clip	float(0.75)        		//

// «Аномалия»: яркость по BT.709, как в её anomaly_shaders.h
#define	LUMINANCE_VECTOR	float3(0.2125, 0.7154, 0.0721)
// «Аномалия»: тени облаков на земле от солнца (текстура sunmask, как USE_SUNMASK в её common.h)
#define	USE_SUNMASK
// «Аномалия»: x — плотность дождя текущей погоды (движок, режим «Аномалии»), y — влажность
uniform float4	rain_params;

//////////////////////////////////////////////////////////////////////////////////////////
#ifndef SMAP_size
#define SMAP_size	1024.0
#endif
//////////////////////////////////////////////////////////////////////////////////////////

#endif	//	common_defines_h_included