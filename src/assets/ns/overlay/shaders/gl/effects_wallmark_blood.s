-- «Народная солянка»: кровь на стенах (effects\wallmark_blood мода, Screen Space Shaders, DX11) для GL — обычная
-- смешиваемая отметка; без своей программы мода (её сила ssfx_blood_decals задаётся настройками, у нас их нет)
function normal(shader, t_base, t_second, t_detail)
	shader:begin("wmark", "simple")
		: sorting(3, false)
		: blend(true, blend.srcalpha, blend.invsrcalpha)
		: aref(true, 0)
		: zb(true, false)
		: fog(false)
		: wmark(true)
	shader:sampler("s_base") :texture(t_base)
	shader:dx10color_write_enable(true, true, true, false)
end
