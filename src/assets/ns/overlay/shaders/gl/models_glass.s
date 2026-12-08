-- «Народная солянка»: models\glass мода (ogsr_glass, DX11: преломление картинки за стеклом) для GL — прозрачное
-- стекло с отражением окружения и искажением за ним (как models\transparent); своего преломления у нас нет
function normal(shader, t_base, t_second, t_detail)
	shader:begin("model_env_lq", "model_env_lq")
		: fog(true)
		: zb(true, false)
		: blend(true, blend.srcalpha, blend.invsrcalpha)
		: aref(true, 0)
		: sorting(3, true)
	shader:sampler("s_base") :texture(t_base)
	shader:sampler("s_env") :texture("$user$env_s0")
end

function l_special(shader, t_base, t_second, t_detail)
	shader:begin("model_distort4glass", "particle_distort")
		: sorting(3, true)
		: blend(true, blend.srcalpha, blend.invsrcalpha)
		: zb(true, false)
		: fog(false)
		: distort(true)
	shader:sampler("s_base") :texture(t_base)
	shader:sampler("s_distort") :texture("pfx\\pfx_dist_glass")
end
