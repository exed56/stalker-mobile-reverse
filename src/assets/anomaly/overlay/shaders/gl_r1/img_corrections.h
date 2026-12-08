#ifndef IMG_CORRECTIONS_H
#define IMG_CORRECTIONS_H

#include "anomaly_shaders.h"

uniform float3	pp_img_corrections;
uniform float3	pp_img_cg;

float3 img_corrections(float3 img)
{
	img	*= pp_img_corrections.x;
	float	fLum	= dot(img, LUMINANCE_VECTOR);
	float3	cColor	= lerp(float3(0.0), pp_img_cg, saturate(fLum*2.0));
	cColor	= lerp(cColor, float3(1.0), saturate(fLum-0.5)*2.0);
	if (pp_img_cg.x > 0.0 || pp_img_cg.y > 0.0 || pp_img_cg.z > 0.0)
		img	= saturate(lerp(img, cColor, saturate(fLum*0.15)));
	img	= lerp(img, float3(dot(img, LUMINANCE_VECTOR)), 1.0-pp_img_corrections.z);
	img	= pow(img, float3(1.0/pp_img_corrections.y));
	return img;
}

#endif
