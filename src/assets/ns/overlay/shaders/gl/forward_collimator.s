-- «Народная солянка»: описание шейдера мода (shaders\r3) для GL: dx10texture заменён на sampler, программы есть в GL
function normal(shader, t_base, t_second, t_detail)
      shader:begin("model_def_lplanes", "base_lplanes")
          :fog(true)
          :zb(true, false)
          :blend(true, blend.srcalpha, blend.invsrcalpha)
          :aref(true, 0)
          :sorting(2, true)
          :distort(true)
      shader:sampler("s_base"):texture(t_base)
      shader:sampler("s_tonemap"):texture("$user$tonemap")

end
