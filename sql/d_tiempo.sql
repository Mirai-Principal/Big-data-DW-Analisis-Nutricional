-- Active: 1704342718101@@127.0.0.1@5432@practica_1@edw
--drop table dsa.d_tiempo

--truncate cascade table edw.d_tiempo
--SET lc_time TO 'es_ES';

--2002 al 2030

create or replace function edw.llenar_d_tiempo(anio_inicio int, anio_fin int)
returns void
as
$$
begin
	-- Rellenar la dimensión de tiempo con datos
	INSERT INTO edw.d_tiempo (id_tiempo, anio, mes_nombre, mes_numero, dia)
	SELECT
		to_char(fecha::DATE, 'YYYYMMDD')::INTEGER as id_tiempo_encuesta,
		EXTRACT(YEAR FROM fecha) AS anio,
		case 
			when TRIM(TO_CHAR(fecha, 'Month')) = 'January' then 'Enero'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'February' then 'Febrero'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'March' then 'Marzo'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'April' then 'Abril'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'May' then 'Mayo'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'June' then 'Junio'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'July' then 'Julio'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'August' then 'Agosto'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'September' then 'Septiembre'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'October' then 'Octubre'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'November' then 'Noviembre'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'December' then 'Diciembre'
		end
		AS mes_nombre,
		EXTRACT(MONTH FROM fecha) AS mes_numero,
		fecha::DATE AS dia
	FROM
		generate_series( (anio_inicio ||'-01-01')::date, (anio_fin || '-12-31')::date, interval '1 day') fecha;
end
$$ language plpgsql;
