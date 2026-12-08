-- stalker-mobile.ru: стекло коллиматоров и прицелов оружейных сборок (BaS: текстура wpn\wpn_lenses — тёмное стекло
-- с прозрачностью ~66%). Встроенная модель из shaders.xr смешивала его «поверх» — в коллиматоре была темнота.
-- Здесь стекло прибавляет блик к картинке (srcalpha, one): тёмная текстура почти ничего не добавляет, сквозь стекло
-- видно, а отблеск по краю (затухание по углу — model_def_lplanes) остаётся.
function normal   (shader, t_base, t_second, t_detail)
	  shader:begin  ("model_def_lplanes","bas_glass_lens")
      : fog       	(false)
      : zb        	(true,false)
      : blend     	(true,blend.srcalpha,blend.one)
      : aref      	(true,0)
      : sorting	  	(2,true)
	shader:dx10texture	("s_base",	t_base)
	shader:dx10sampler	("smp_base")
end
