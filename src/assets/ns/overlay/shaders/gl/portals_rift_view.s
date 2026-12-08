-- «Народная солянка»: portals_rift_view.s мода (shaders\r3) для GL; глубина сцены (s_position) мягким частицам порталов не нужна
function normal(shader, t_base, t_second, t_detail)
    shader:begin("portals_world", "portals_rift_view")
        :sorting(3, false)
        :blend(true, blend.srcalpha, blend.invsrcalpha)
        :aref(false, 0)
        :zb(true, false)
        :fog(false)
        :distort(true)

    shader:sampler("s_base"):texture(t_base)
end

function l_special(shader, t_base, t_second, t_detail)
    shader:begin("portals_world", "portals_rift_distort")
        :sorting(3, false)
        :blend(true, blend.srcalpha, blend.invsrcalpha)
        :aref(false, 0)
        :zb(true, false)
        :fog(false)
        :distort(true)
end
