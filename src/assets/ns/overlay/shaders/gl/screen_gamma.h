#ifndef SCREEN_GAMMA_H
#define SCREEN_GAMMA_H
// Яркость/гамма/контраст из настроек (на Андроиде гаммы окна нет). Формула — как CGammaControl::GenLUT.
// x = 1/гамма, y = яркость/2, z = контраст/2, w = включено (0 — по умолчанию и когда кадр ещё не итоговый)
uniform float4 gamma_params;

float3 apply_screen_gamma(float3 c)
{
	if (gamma_params.w < 0.5)
		return c;
	c = saturate(c);
	return saturate((gamma_params.z + 0.5) * pow(c, gamma_params.xxx) + (gamma_params.y - 0.5) * 0.5 - gamma_params.z * 0.5 + 0.25);
}
#endif
