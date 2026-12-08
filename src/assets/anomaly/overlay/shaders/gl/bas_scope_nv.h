// Общая часть ночных прицелов сборки «Boomsticks and Sharpsticks» (models_scope_nv_1..3.ps).
// Пара: model_def_lplanes.vs → iostructs\p_lplanes.h (tc0 — развёртка стекла, c0 не нужен).
// Перед включением задать BAS_NV_BRIGHTNESS, BAS_NV_TINT, BAS_NV_NOISE, BAS_NV_FLICK.
//
// Про оттенок: в оригинале цвет записан как «(0.1, 1.0, 0.1)» без float3 — для HLSL это оператор
// «запятая», и в игре на ПК берётся последнее число на все три канала (серая картинка, а не зелёная).
// Повторяем то, что видно на ПК: BAS_NV_TINT — одно число.
#include "common.h"
#include "iostructs\p_lplanes.h"

uniform float4	m_hud_params;	// x — прозрачность стекла
uniform float4	m_blender_mode;	// z == 1 — второй вьюпорт (картинка в прицеле) включён
uniform float4	screen_res;
Texture2D	s_vp2;	// $user$viewport2

// Яркость по весам самой «Аномалии» (у «Зова» LUMINANCE_VECTOR другой)
#define	BAS_NV_LUM	float3(0.2125, 0.7154, 0.0721)

float bas_nv_squeeze(float v, float factor)
{
	return (v - 0.5) / factor + 0.5;
}

float4 _main ( v2p I )
{
	float4	grid	= tex2D(s_base, I.tc0);	// сетка и корпус прицела

	// Сжатие по ширине под соотношение сторон экрана, как у model_scope_lense
	float2	uv	= float2(bas_nv_squeeze(I.tc0.x, screen_res.x / screen_res.y), I.tc0.y);
	// Цель второго вьюпорта в ОпенГЛ перевёрнута по вертикали
	float4	scene	= tex2D(s_vp2, float2(uv.x, 1.0 - uv.y));

	float	grain	= frac(sin(dot(uv, float2(12.0, 78.0) + timers.x)) * 43758.0);
	float	lum	= dot(scene.rgb, BAS_NV_LUM * BAS_NV_BRIGHTNESS);

	if (m_blender_mode.z == 1.0)
	{
		scene.rgb	= float3(BAS_NV_TINT) * lum;			// одноцветная картинка
		scene.rgb	+= float3(grain * BAS_NV_NOISE);		// зерно
		scene.rgb	+= float3(BAS_NV_FLICK * sin(timers.x * 73.0));	// мерцание
	}
	else
	{
		// Второго вьюпорта в нашем движке нет: стекло прозрачное — сквозь него виден приближенный при прицеливании
		// мир, поверх — сетка (на ПК без картинки в линзе стекло гасилось в сто раз и выходило чёрным)
		return float4(grid.rgb, grid.a * m_hud_params.x);
	}

	float3	col	= lerp(scene.rgb, grid.rgb, grid.a);
	return float4(col, m_hud_params.x);
}
