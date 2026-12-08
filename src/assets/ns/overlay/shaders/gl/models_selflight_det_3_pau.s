-- «Народная солянка»: описание шейдера мода (shaders\r3) для GL: dx10texture заменён на sampler, программы есть в GL
function normal(shader, t_base, t_second, t_detail)
    shader:begin("model_distort4ghost", "particle_hard")  -- particle_alphaonly
		:sorting(3, true)
		:blend(true, blend.srccolor, blend.invsrcalpha)
		:aref(true, 0)
        :fog(false)
        :zb(true, true)
		:distort(true)
		
    shader:dx10stencil(true, cmp_func.always,
        255, 127,
        stencil_op.keep, stencil_op.replace, stencil_op.keep)
    shader:dx10stencil_ref(1)

    shader:sampler("s_base"):texture(t_base)
    shader:sampler("s_bump"):texture(t_base .. "_bump")
    shader:sampler("s_bumpX"):texture(t_base .. "_bump#")


end

function l_special(shader, t_base, t_second, t_detail)
    shader:begin("model_distort4ghost", "particle_distort")
		:sorting(3, true)
		:blend(true, blend.srcalpha, blend.invsrcalpha)
        :zb(true, true)
        :fog(false)
		:distort(true)
        :emissive(true)
	shader:sampler("s_base"):texture(t_base)
	shader:sampler("s_distort"):texture("pfx\\pfx_dist_glass")  --:texture  (t_base) -- ("pfx\\pfx_dist_glass2")

end