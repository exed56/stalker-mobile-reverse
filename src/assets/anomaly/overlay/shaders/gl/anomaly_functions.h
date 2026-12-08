#ifndef ANOMALY_FUNCTIONS_H
#define ANOMALY_FUNCTIONS_H

#ifndef SKY_EPS
#define SKY_EPS		float(0.001)
#endif
#ifndef FARPLANE
#define FARPLANE	float(180.0)
#endif

float2 flip_tc(float2 tc)
{
	return float2(tc.x, 1.0 - tc.y);
}

float4 proj_to_screen(float4 proj)
{
	float4 screen = proj;
	screen.x = (proj.x + proj.w);
	screen.y = (proj.w - proj.y);
	screen.xy *= 0.5;
	return screen;
}

float normalize_depth(float depth)
{
	return saturate(depth/100.0);
}

float is_not_sky(float depth)
{
	return step(SKY_EPS, depth);
}

#endif
