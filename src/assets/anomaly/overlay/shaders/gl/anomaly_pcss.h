#ifndef ANOMALY_PCSS_H
#define ANOMALY_PCSS_H

// Мягкие тени «Аномалии» (r3/shadow.h, shadow_pcss): поиск заслоняющих по сырой глубине карты теней
// (9 точек через 5 текселей), по среднему расстоянию до заслоняющего — радиус полутени, затем выборка
// по диску Пуассона со сравнением глубины. Сырую глубину даёт s_dmap: в режиме «Аномалии» движок
// привязывает его к той же текстуре, что и s_smap, без сравнения и с выборкой по точкам.
// Число выборок по качеству солнечных теней r2_sun_quality: низкое 1, среднее 8, высокое 12.

#define PCSS_PIXEL		5
#define PCSS_STEP		5
#define PCSS_PIXEL_MIN	1.0
#define PCSS_SUN_WIDTH	150.0

#if XR_SUN_Q >= 4
#define PCSS_NUM_SAMPLES	32
#elif XR_SUN_Q == 3
#define PCSS_NUM_SAMPLES	20
#elif XR_SUN_Q == 2
#define PCSS_NUM_SAMPLES	12
#elif XR_SUN_Q == 1
#define PCSS_NUM_SAMPLES	8
#else
#define PCSS_NUM_SAMPLES	1
#endif

const float2 an_poisson_disk[32] = float2[32]
(
	float2(0.0617981, 0.07294159),
	float2(0.6470215, 0.7474022),
	float2(-0.5987766, -0.7512833),
	float2(-0.693034, 0.6913887),
	float2(0.6987045, -0.6843052),
	float2(-0.9402866, 0.04474335),
	float2(0.8934509, 0.07369385),
	float2(0.1592735, -0.9686295),
	float2(-0.05664673, 0.995282),
	float2(-0.1203411, -0.1301079),
	float2(0.1741608, -0.1682285),
	float2(-0.09369049, 0.3196758),
	float2(0.185363, 0.3213367),
	float2(-0.1493771, -0.3147511),
	float2(0.4452095, 0.2580113),
	float2(-0.1080467, -0.5329178),
	float2(0.1604507, 0.5460774),
	float2(-0.4037193, -0.2611179),
	float2(0.5947998, -0.2146744),
	float2(0.3276062, 0.9244621),
	float2(-0.6518704, -0.2503952),
	float2(-0.3580975, 0.2806469),
	float2(0.8587891, 0.4838005),
	float2(-0.1596546, -0.8791054),
	float2(-0.3096867, 0.5588146),
	float2(-0.5128918, 0.1448544),
	float2(0.8581337, -0.424046),
	float2(0.1562584, -0.5610626),
	float2(-0.7647934, 0.2709858),
	float2(-0.3090832, 0.9020988),
	float2(0.3935608, 0.4609676),
	float2(0.3929337, -0.5010948)
);

float shadow_pcss( float4 tc )
{
	tc.xyz /= tc.w;

	int2	uv		= int2(tc.xy*float(SMAP_size));
	int2	uv_max	= int2(int(SMAP_size) - 1);
	float	zBlock	= tc.z - 0.0001;
	float	avgBlockerDepth	= 0.0;
	float	blockerCount	= 0.0;

	for (int row = -PCSS_PIXEL; row <= PCSS_PIXEL; row += PCSS_STEP)
	{
		for (int col = -PCSS_PIXEL; col <= PCSS_PIXEL; col += PCSS_STEP)
		{
			float	shadowMapDepth	= texelFetch(s_dmap, clamp(uv + int2(col, row), int2(0), uv_max), 0).x;
			float	b1	= (shadowMapDepth < zBlock) ? 1.0 : 0.0;
			blockerCount	+= b1;
			avgBlockerDepth	+= shadowMapDepth*b1;
		}
	}

	// все 9 точек свободны — свет, все заслонены — тень
	if (blockerCount < 1.0 || blockerCount >= 9.0)
		return 1.0 - min(1.0, blockerCount);

	avgBlockerDepth /= blockerCount;
	float	fRatio	= saturate(((tc.z - avgBlockerDepth)*PCSS_SUN_WIDTH)/avgBlockerDepth);
	fRatio	*= fRatio;
	fRatio	= max(PCSS_PIXEL_MIN, fRatio*float(PCSS_PIXEL))/float(SMAP_size);

	float s = 0.0;
	for (int i = 0; i < PCSS_NUM_SAMPLES; ++i)
	{
		float2 offset = an_poisson_disk[i]*fRatio;
		s += texture(s_smap, float3(tc.xy + offset, tc.z));
	}
	return s/float(PCSS_NUM_SAMPLES);
}

#endif
