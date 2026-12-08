-- Экран 3D-КПК «Аномалии» (r3/pda_overlay.s) для динамики GLES: окно КПК из цели $user$ui поверх экрана модели.
-- Без этого сценария динамика не находила шейдер pda_overlay, и сквозь стекло КПК было видно мир.
function normal                (shader, t_base, t_second, t_detail)
	shader:begin		("model_def_lplanes","pda_overlay")
			:fog		(true)
			:zb			(true,false)
			:blend		(true,blend.srcalpha,blend.invsrcalpha)
			:aref		(true,0)
			:sorting	(2,true)
			:distort	(true)
	shader:sampler        ("s_base")       :texture  (t_base)
	shader:sampler        ("s_pdascreen")  :texture  ("$user$ui")   : clamp()
end
