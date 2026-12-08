-- «Народная солянка»: метка коллиматора (шейдер мода для DX11, перенесён на GL). Метка берётся из текстуры по
-- координатам экрана (всегда в центре, как у настоящего коллиматора) и видна только при вскидке (m_hud_params.x)
function normal(shader, t_base, t_second, t_detail)
	shader:begin("model_def_lplanes", "models_lfo_light_dot_weapons")
		: fog(true)
		: zb(true, false)
		: blend(true, blend.srcalpha, blend.invsrcalpha)
		: aref(true, 0)
		: sorting(2, true)
	shader:sampler("s_base") :texture(t_base) : clamp() : f_linear()
end
