-- «Народная солянка»: portals_coordinate_frame.s мода (shaders\r3) для GL; глубина сцены (s_position) мягким частицам порталов не нужна
function normal(shader, t_base, t_second, t_detail)
    shader:begin("portals_world", "portals_coordinate_frame")
        :sorting(3, false)
        :blend(true, blend.one, blend.one)
        :aref(false, 0)
        :zb(true, false)
        :fog(false)
end
