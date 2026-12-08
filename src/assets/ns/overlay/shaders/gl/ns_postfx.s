-- «Народная солянка»: экранные эффекты мода одним проходом (ПНВ, тепловизор, стекло маски, капли, линза прицела).
-- Движок: xray-16/src/Layers/xrRenderPC_GL/gl_rendertarget_phase_ns.cpp. t_base — текстура трещин маски
-- shaders\gasmasks\mask_nm_N по состоянию шлема (текстуры из архивов мода).
function normal(shader, t_base, t_second, t_detail)
	shader:begin("stub_notransform_postpr", "ns_postfx")
		: fog(false)
		: zb(false, false)
	shader:sampler("s_image")    :texture("$user$generic")	: clamp() : f_linear()
	shader:sampler("s_position") :texture("$user$position")	: clamp() : f_none()
	shader:sampler("s_ns_mask")  :texture(t_base)			: clamp() : f_linear()
	shader:sampler("s_ns_heat")  :texture("shaders\\scope_utility\\heat_map")	: clamp() : f_linear()
	shader:sampler("s_ns_dirt")  :texture("shaders\\scope_utility\\dirt")		: wrap() : f_linear()
	shader:sampler("s_ns_lut")   :texture("shaders\\lut_atlas")	: clamp() : f_linear()
	shader:sampler("s_ns_shafts"):texture("$user$ns_shafts1")	: clamp() : f_linear()
	shader:sampler("s_normal")   :texture("$user$normal")	: clamp() : f_none()
	shader:sampler("s_diffuse")  :texture("$user$albedo")	: clamp() : f_none()
end
