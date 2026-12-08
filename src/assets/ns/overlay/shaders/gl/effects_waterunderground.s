-- «Народная солянка»: вода мода (shaders\r3, effects_waterunderground) для GL — на нашей программе воды «Тени»;
-- у OGSR своя программа с буферами сцены, которых у нас нет. Без этого файла поверхность не рисовалась.
local tex_base = "water\\water_ryaska1"
local tex_nmap = "fx\\water_normal"
local tex_dist = "water\\water_dudv"
function normal(shader, t_base, t_second, t_detail)
  shader:begin("water", "water")
        :sorting(2, false)
        :blend(false, blend.srcalpha, blend.invsrcalpha)
        :zb(true, false)
        :distort(true)
        :fog(true)
  shader:dx10color_write_enable(true, true, true, false)
  shader:sampler("s_base"):texture(tex_base)
  shader:sampler("s_nmap"):texture(tex_nmap)
  shader:sampler("s_env0"):texture("$user$sky0"):clamp()
  shader:sampler("s_env1"):texture("$user$sky1"):clamp()
end
function l_special(shader, t_base, t_second, t_detail)
  shader:begin("waterd", "waterd")
        :sorting(2, true)
        :blend(true, blend.srcalpha, blend.invsrcalpha)
        :zb(true, false)
        :fog(false)
        :distort(true)
  shader:sampler("s_base"):texture(tex_base)
  shader:sampler("s_distort"):texture(tex_dist)
end
