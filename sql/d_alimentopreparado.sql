select 
	cod_alimentoprep as cod_alimento,
	nombre as alimento,
	case
		when porcentaje_comestible < 0 then 9999999
		else porcentaje_comestible
	end
	as porcentaje_comestible,
	current_timestamp at time zone 'utc' as etl_fecha_carga
from dsa.alimento_preparado