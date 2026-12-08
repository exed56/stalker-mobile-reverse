-- «Народная солянка»: светящийся экран с текстурой в YUV (мод, DX11) для GL
function normal(shader, t_base, t_second, t_detail)
	shader:begin("deffer_model_flat", "deffer_base_flat_yuv")
		: fog(false)
		: emissive(true)
	shader:sampler("s_base") :texture(t_base)
	shader:dx10stencil(true, cmp_func.always, 255, 127, stencil_op.keep, stencil_op.replace, stencil_op.keep)
	shader:dx10stencil_ref(1)
end

function l_special(shader, t_base, t_second, t_detail)
	shader:begin("deffer_model_flat", "accum_emissivel_yuv")
		: zb(true, false)
		: fog(false)
		: emissive(true)
	shader:sampler("s_base") :texture(t_base)
end
