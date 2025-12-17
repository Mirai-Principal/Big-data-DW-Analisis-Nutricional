INSERT INTO edw.h_ingesta(
	id_ubi_geo, id_persona, id_alimento, id_tiempo_encuesta, cantidad_personas, consumo, etl_fecha_carga)
select distinct 
	coalesce(d_ubi_geo.id_ubi_geo, 0) as id_ubi_geo,
	d_persona.id_persona,
	coalesce(d_alimento.id_alimento, 0) as id_alimento,
	coalesce(to_char(ingesta.fecha_encuesta, 'YYYYMMDD')::integer, 19000101) as id_tiempo_encuesta,
	1 as cantidad_personas,
	sum(ingesta.consumo_gramos) as consumo,
	current_timestamp at time zone 'utc' as etl_fecha_carga
	
from dsa.ingesta
join edw.d_persona
	on d_persona.cod_familia = ingesta.idenfam
	and d_persona.cod_persona = ingesta.nroorden
left join edw.d_alimentopreparado as d_alimento
	on d_alimento.cod_alimento = ingesta.cod_alimentoprep
join dsa.familia
	on familia.idenfam = ingesta.idenfam
join edw.d_ubi_geo
	on TRANSLATE(d_ubi_geo.pais, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') = familia.pais 
	and (TRANSLATE(d_ubi_geo.parroquia, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') = familia.ciudad
		 or TRANSLATE(d_ubi_geo.parroquia, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') like familia.ciudad || '%' )
group by (
	d_ubi_geo.id_ubi_geo,
	d_persona.id_persona,
	d_alimento.id_alimento,
	id_tiempo_encuesta)
