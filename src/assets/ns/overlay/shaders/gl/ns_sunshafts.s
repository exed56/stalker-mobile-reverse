-- «Народная солянка»: экранные лучи солнца (ns_ss_sunshafts) своим кодом по мотивам ssss_ogse OGSR.
-- Движок: gl_rendertarget_phase_ns.cpp (ns_render_shafts). 0 — маска неба, 1 — размытие к солнцу; цели в полэкрана.
function element_0(shader, t_base, t_second, t_detail)
	shader:begin("stub_notransform_postpr", "ns_sunshafts_mask")
		: fog(false)
		: zb(false, false)
	shader:sampler("s_position") :texture("$user$position")	: clamp() : f_none()
end

function element_1(shader, t_base, t_second, t_detail)
	shader:begin("stub_notransform_postpr", "ns_sunshafts_blur")
		: fog(false)
		: zb(false, false)
	shader:sampler("s_ns_mask0") :texture("$user$ns_shafts0")	: clamp() : f_linear()
end
