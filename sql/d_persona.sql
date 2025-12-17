select 
	idenfam as cod_familia,
	nroorden as cod_persona,
	nombres as persona,
	fecnacimiento as fecha_nacimiento,
	case
		when talla < 0 then 9999999
		else talla
	end
	as talla,
	coalesce(educacion."﻿codigo", 9999999) as cod_eduacion,
	coalesce(educacion.educacion,  'Desconocido') as educacion,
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
	coalesce(parentesco."﻿cod_parentesco", 9999999)	as cod_parentesco,
	coalesce(parentesco.parentesco, 'Desconocido')	as parentesco,
	coalesce(sujeto_estudio.codigo, 9999999) as cod_sujeto_estudio,
	coalesce(sujeto_estudio.sujeo_estudio, 'Desconocido') as sujeto_estudio,
	coalesce(actividad."﻿codigo", 9999999) as cod_actividad,
	coalesce(actividad.actividad, 'Desconocido') as actividad,
	current_timestamp at time zone 'utc' as etl_fecha_carga
from dsa.persona
left join dsa.educacion on educacion."﻿codigo" = persona.educacion
join dsa.sexo on sexo.codigo = persona.sexo
join dsa.parentesco on parentesco."﻿cod_parentesco" = persona.parentesco
left join dsa.sujeto_estudio on sujeto_estudio.codigo = persona.sujeto_estudio
left join dsa.actividad on actividad."﻿codigo" = persona.actividad;