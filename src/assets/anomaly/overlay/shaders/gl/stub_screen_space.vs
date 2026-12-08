#include "common.h"
#include "iostructs\v_screen.h"

uniform float4	screen_res;

p_screen _main ( v2p_screen I )
{
	p_screen O;
	O.hpos.x	= I.HPos.x * screen_res.z * 2.0 - 1.0;
	O.hpos.y	= I.HPos.y * screen_res.w * 2.0 - 1.0;
	O.hpos.zw	= I.HPos.zw;

	O.tc0		= I.tc0;

	return O;
}
