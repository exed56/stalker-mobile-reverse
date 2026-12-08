-- «Народная солянка»: экран КПК мода (shaders\r3) для GL. Второго вьюпорта ($user$viewport2) у нас нет —
-- КПК открывается окном, поэтому экран модели берёт свою текстуру.
function normal(shader, t_base, t_second, t_detail)
      shader:begin("model_def_lplanes", "models_pda_screen")
          :fog(true)
          :zb(true, false)
          :blend(true, blend.srcalpha, blend.invsrcalpha)
          :aref(true, 0)
          :sorting(2, true)
          :distort(true)
      shader:sampler("s_base"):texture(t_base)
      shader:sampler("s_load"):texture("ui\\ui_pda_loadscreen")
end
