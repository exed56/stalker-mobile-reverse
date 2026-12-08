-- «Народная солянка»: portals_strelok_door.s мода (shaders\r3) для GL; глубина сцены (s_position) мягким частицам порталов не нужна
function normal(shader, t_base, t_second, t_detail)
    shader:begin("particle", "portals_strelok_door")
        :sorting(3, false)
        :blend(true, blend.srcalpha, blend.invsrcalpha)
        :aref(false, 0)
        :zb(true, false)
        :fog(false)

    shader:sampler("s_base"):texture(t_base)
end
