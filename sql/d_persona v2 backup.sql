select 
	idenfam as cod_familia,
	nroorden as cod_persona,
	nombres as persona,
	fecnacimiento as fecha_nacimiento,
	case
		when talla < 0 then 999
		else talla
	end
	as talla,
	case
		when educacion."﻿codigo" is null then 99
		else educacion."﻿codigo"
	end
	as cod_eduacion,
	case
		when educacion.educacion is null then 'Desconocido'
		else educacion.educacion
	end
	as educacion,
	case
		when sexo.codigo = 0 then 'MAS'
		when sexo.codigo = 1 then 'FEM'
		else 'ND'
	end
	as cod_sexo,
	case
		when sexo.sexo = 'Hombre' then 'Masculino'
		when sexo.sexo = 'Mujer' then 'Femenino'
		else 'Desconocido'
	end
	as sexo,
	case
		when parentesco."﻿cod_parentesco" is null then (select max("﻿cod_parentesco") from dsa.parentesco)
		else parentesco."﻿cod_parentesco"
	end
	as cod_parentesco,
	case
		when parentesco.parentesco is null then (select parentesco from dsa.parentesco
												 where "﻿cod_parentesco" = (select max("﻿cod_parentesco") from dsa.parentesco))
		else parentesco.parentesco
	end
	as parentesco,
	case
		when sujeto_estudio.codigo is null then 99
		else sujeto_estudio.codigo
	end
	as cod_sujeto_estudio,
	case
		when sujeto_estudio.sujeo_estudio is null then 'Desconocido'
		else sujeto_estudio.sujeo_estudio
	end
	as sujeto_estudio,
	case
		when actividad."﻿codigo" is null then (select max("﻿codigo") from dsa.actividad)
		else actividad."﻿codigo"
	end
	as cod_actividad,
	case
		when actividad.actividad is null then (select actividad from dsa.actividad
												 where "﻿codigo" = (select max("﻿codigo") from dsa.actividad))
		else actividad.actividad
	end
	as actividad,
	current_timestamp at time zone 'utc' as etl_fecha_carga
from dsa.persona
left join dsa.educacion on educacion."﻿codigo" = persona.educacion
join dsa.sexo on sexo.codigo = persona.sexo
join dsa.parentesco on parentesco."﻿cod_parentesco" = persona.parentesco
left join dsa.sujeto_estudio on sujeto_estudio.codigo = persona.sujeto_estudio
left join dsa.actividad on actividad."﻿codigo" = persona.actividad;

--delete from edw.d_persona where id_persona = 0;