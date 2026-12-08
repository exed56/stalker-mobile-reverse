-- «Народная солянка»: models\lense_window мода (DX11) для GL — отложенная модель, видны только непрозрачные места
-- текстуры (мод сравнивает альфу с 1: hashed_alpha_test(a − 1)); у нас — обычное отсечение по альфе почти у 1
function normal(shader, t_base, t_second, t_detail)
	shader:begin("deffer_model_flat", "deffer_base_aref_flat")
		: fog(false)
		: aref(true, 254)
	shader:sampler("s_base") :texture(t_base)
	shader:dx10stencil(true, cmp_func.always, 255, 127, stencil_op.keep, stencil_op.replace, stencil_op.keep)
	shader:dx10stencil_ref(1)
end
