// Общая часть ночных прицелов BaS для статики (models_scope_nv_1..3.ps).
// Пара: model_env_lq.vs (v_t0 — развёртка стекла, v_fog — туман для r1_out).
// Перед включением задать BAS_NV_BRIGHTNESS, BAS_NV_TINT, BAS_NV_NOISE, BAS_NV_FLICK.
// Оттенок в оригинале записан как «(a, b, c)» без float3 — в HLSL это «запятая», на ПК берётся
// последнее число на все каналы; повторяем это одним числом BAS_NV_TINT.
#include "common.h"
#include "r1_ps.h"

uniform float4	m_hud_params;	// x — прозрачность стекла
uniform float4	m_blender_mode;	// z == 1 — второй вьюпорт включён
uniform float4	screen_res;
uniform sampler2D	s_vp2;	// $user$viewport2

float bas_nv_squeeze(float v, float factor)
{
	return (v - 0.5) / factor + 0.5;
}

void main()
{
	float4	grid	= tex2D(s_base, v_t0.xy);
	float2	uv	= float2(bas_nv_squeeze(v_t0.x, screen_res.x / screen_res.y), v_t0.y);
	// Цель второго вьюпорта в ОпенГЛ перевёрнута по вертикали
	float4	scene	= tex2D(s_vp2, float2(uv.x, 1.0 - uv.y));

	float	grain	= frac(sin(dot(uv, float2(12.0, 78.0) + timers.x)) * 43758.0);
	float	lum	= dot(scene.rgb, float3(0.2125, 0.7154, 0.0721) * BAS_NV_BRIGHTNESS);

	if (m_blender_mode.z == 1.0)
	{
		scene.rgb	= float3(BAS_NV_TINT) * lum;
		scene.rgb	+= float3(grain * BAS_NV_NOISE);
		scene.rgb	+= float3(BAS_NV_FLICK * sin(timers.x * 73.0));
	}
	else
	{
		// второго вьюпорта у нас нет — стекло прозрачное, поверх сетка (оригинал гасил кадр — темнота)
		SV_Target	= r1_out(float4(grid.rgb, grid.a * m_hud_params.x));
		return;
	}

	float3	col	= lerp(scene.rgb, grid.rgb, grid.a);
	SV_Target	= r1_out(float4(col, m_hud_params.x));
}
