-- Active: 1704342718101@@127.0.0.1@5432@practica_1@edw

--colombia
create or replace view dsa.colombia as
select 
    distinct familia.idenfam,
	'divipola_2012' as cod_ubi_geo,
	iso_3166.iso_3166_1_alfa_2 as cod_pais,
	iso_3166.nombre_del_pais as pais,
	colombia.codigo_departamento as cod_provinca,
	colombia.nombre_departamento as provincia,
	colombia.codigo_municipio as cod_canton,
	colombia.nombre_municipio as canton,
	colombia.codigo_centro_poblado as cod_parroquia,
	colombia.nombre_centro_poblado as parroquia
from dsa.familia
join dsa.divipola_2012 as colombia 
on TRANSLATE(colombia.nombre_centro_poblado, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') like familia.ciudad || '%'
	and familia.pais = 'Colombia'
	and colombia.codigo_centro_poblado = '000'
join dsa.iso_3166 on TRANSLATE(iso_3166.nombre_del_pais, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') = familia.pais;

--peru
create or replace view dsa.peru as
select 
    distinct familia.idenfam,
	'inei_2016' as cod_ubi_geo,
	iso_3166.iso_3166_1_alfa_2 as cod_pais,
	iso_3166.nombre_del_pais as pais,
	peru.codigo_departamento as cod_provincia,
	peru.departamento as provincia,
	peru.codigo_provincia as cod_canton,
	peru.provincia as canton,
	peru.codigo_distrito as cod_parroquia,
	peru.distrito as parroquia
from dsa.familia
join dsa.ubigeo_inei_2016 as peru 
on TRANSLATE(peru.distrito, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') = familia.ciudad
	and familia.pais = 'Peru'
	and peru.codigo_distrito = '01'
join dsa.iso_3166 on TRANSLATE(iso_3166.nombre_del_pais, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') = familia.pais;

--ecuador
create or replace view dsa.ecuador as
select 
    distinct familia.idenfam,
	'dpa_2023' as cod_ubi_geo,
	iso_3166.iso_3166_1_alfa_2 as cod_pais,
	iso_3166.nombre_del_pais as pais,
	ecuador.dpa_provin as cod_provincia,
	ecuador.dpa_despro as provincia,
	ecuador.dpa_canton as cod_canton,
	ecuador.dpa_descan as canton,
	ecuador.dpa_parroq as cod_parroquia,
	ecuador.dpa_despar as parroquia
from dsa.familia
join dsa.dpa_2023 as ecuador 
on TRANSLATE(ecuador.dpa_despar, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') = familia.ciudad
	and familia.pais = 'Ecuador'
	and ecuador.dpa_parroq = '50'
join dsa.iso_3166 on TRANSLATE(iso_3166.nombre_del_pais, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') = familia.pais;

create or replace view dsa.ubi_geo_p1 as
select * from dsa.ecuador
union
select * from dsa.colombia
union
select * from dsa.peru;


--carga edw.d_ubi_geo
select
	distinct
	cod_ubi_geo,
	cod_pais,
	pais,
	cod_provincia,
	provincia,
	cod_canton,
	canton,
	cod_parroquia,
	parroquia,
	current_timestamp at time zone 'utc' as etl_fecha_carga
from dsa.ubi_geo_p1;
