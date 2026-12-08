#ifndef ANOMALY_POST_H
#define ANOMALY_POST_H

// Финальное сведение кадра «Аномалии» (r3/combine_2_naa.ps, img_corrections.h, tonemapping.h):
// свечение накладывается «экраном» (blend_soft), затем по желанию тональная кривая Uncharted 2
// (команды r2_tnmp_*, по умолчанию выключена), затем экспозиция, цветокоррекция, насыщенность и гамма
// из меню (r__exposure, r__gamma, r__saturation → pp_img_corrections; r__color_grading → pp_img_cg).
// Яркость считается по LUMINANCE_VECTOR «Аномалии» (BT.709), его ставит gl_anomaly.py в common_defines.h.

uniform float4	pp_img_corrections;
uniform float4	pp_img_cg;

uniform float	tnmp_a;
uniform float	tnmp_b;
uniform float	tnmp_c;
uniform float	tnmp_d;
uniform float	tnmp_e;
uniform float	tnmp_f;
uniform float	tnmp_w;
uniform float	tnmp_exposure;
uniform float	tnmp_gamma;
uniform float	tnmp_onoff;

float3 an_blend_soft(float3 a, float3 b)
{
	return 1.0 - (1.0 - a)*(1.0 - b);
}

float3 an_uncharted2(float3 color)
{
	color *= tnmp_exposure;
	color = ((color*(tnmp_a*color + tnmp_c*tnmp_b) + tnmp_d*tnmp_e) / (color*(tnmp_a*color + tnmp_b) + tnmp_d*tnmp_f)) - tnmp_e/tnmp_f;
	float white = ((tnmp_w*(tnmp_a*tnmp_w + tnmp_c*tnmp_b) + tnmp_d*tnmp_e) / (tnmp_w*(tnmp_a*tnmp_w + tnmp_b) + tnmp_d*tnmp_f)) - tnmp_e/tnmp_f;
	color /= white;
	return pow(max(color, float3(0.0)), float3(1.0/tnmp_gamma));
}

float3 anomaly_img_corrections(float3 img)
{
	// Константа не задана (ноль) — оставить кадр как есть, а не делить на ноль в гамме.
	if (pp_img_corrections.y <= 0.0)
		return img;

	// экспозиция
	img *= pp_img_corrections.x;

	// цветокоррекция: при нулевом r__color_grading (по умолчанию) не действует
	float	lum	= dot(img, LUMINANCE_VECTOR);
	float3	cColor	= lerp(float3(0.0), pp_img_cg.xyz, saturate(lum*2.0));
	cColor	= lerp(cColor, float3(1.0), saturate(lum - 0.5)*2.0);
	if (pp_img_cg.x > 0.0 || pp_img_cg.y > 0.0 || pp_img_cg.z > 0.0)
		img = saturate(lerp(img, cColor, saturate(lum*0.15)));

	// насыщенность
	img = lerp(img, float3(dot(img, LUMINANCE_VECTOR)), 1.0 - pp_img_corrections.z);

	// гамма
	return pow(max(img, float3(0.0)), float3(1.0/pp_img_corrections.y));
}

#endif
