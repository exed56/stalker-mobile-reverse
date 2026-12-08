-- «Народная солянка»: точка лазерного целеуказателя (particles\laser мода, DX11) для GL — сложение с фоном
function normal(shader, t_base, t_second, t_detail)
	shader:begin("particle", "particles_laser")
		: sorting(3, false)
		: blend(true, blend.one, blend.one)
		: aref(false, 0)
		: zb(true, false)
		: fog(false)
	shader:sampler("s_base") :texture(t_base)
end
