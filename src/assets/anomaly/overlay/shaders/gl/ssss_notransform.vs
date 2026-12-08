#include "common.h"
#include "iostructs\v_ssss.h"

uniform float4	screen_res;

v2p_ssss _main ( v_ssss I )
{
	v2p_ssss O;

	I.P.xy		+= 0.5;
	O.HPos.x	= I.P.x * screen_res.z * 2.0 - 1.0;
	O.HPos.y	= I.P.y * screen_res.w * 2.0 - 1.0;
	O.HPos.zw	= I.P.zw;

	O.tc0		= I.tc0;

	return O;
}
