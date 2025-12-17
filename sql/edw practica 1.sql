-- Active: 1704342718101@@127.0.0.1@5432@practica_1
--DROP sequence s_id;

create sequence edw.s_id
increment 1
minvalue 0
start 0;

/*==============================================================*/
/* Table: d_alimentopreparado                                   */
/*==============================================================*/
create table edw.d_alimentopreparado (
   id_alimento          serial               not null,
   cod_alimento         int4                 null,
   alimento             varchar(70)          null,
   porcentaje_comestible int4                 null,
   etl_fecha_carga      timestamp            null default current_timestamp,
   etl_version          int4                 null,
   etl_date_from        timestamp            null,
   etl_date_to          timestamp            null,
   constraint pk_d_alimentopreparado primary key (id_alimento)
);

/*==============================================================*/
/* Table: d_persona                                             */
/*==============================================================*/
create table edw.d_persona (
   id_persona           serial               not null,
   cod_familia          int4                 null,
   cod_persona          int4                 null,
   persona              varchar(11)          null,
   fecha_nacimiento     date                 null,
   talla                float8               null,
   cod_educacion        int4                 null,
   educacion            varchar(25)          null,
   cod_sexo             varchar(3)           null,
   sexo                 varchar(11)          null,
   cod_parentesco       int4                 null,
   parentesco           varchar(20)          null,
   cod_sujeto_estudio   int4                 null,
   sujeto_estudio       varchar(30)          null,
   cod_actividad        int4                 null,
   actividad            varchar(40)          null,
   etl_fecha_carga      timestamp            null default current_timestamp,
   etl_version          int4                 null,
   etl_date_from        timestamp            null,
   etl_date_to          timestamp            null,
   constraint pk_d_persona primary key (id_persona)
);

/*==============================================================*/
/* Table: d_tiempo                                              */
/*==============================================================*/
create table edw.d_tiempo (
   id_tiempo            int4                 not null,
   anio                 int4                 null,
   mes_nombre           varchar(11)          null,
   mes_numero           int4                 null,
   dia                  date                 null,
   constraint pk_d_tiempo primary key (id_tiempo)
);

/*==============================================================*/
/* Table: d_ubi_geo                                             */
/*==============================================================*/
create table edw.d_ubi_geo (
   id_ubi_geo           serial               not null,
   cod_ubi_geo          varchar(15)          null,
   cod_pais             varchar(2)           null,
   pais                 varchar(15)          null,
   cod_provincia        varchar(3)           null,
   provincia            varchar(15)          null,
   cod_canton           varchar(3)           null,
   canton               varchar(40)          null,
   cod_parroquia        varchar(3)           null,
   parroquia            varchar(40)          null,
   etl_fecha_carga      timestamp            null default current_timestamp,
   etl_version          int4                 null,
   etl_date_from        timestamp            null,
   etl_date_to          timestamp            null,
   constraint pk_d_ubi_geo primary key (id_ubi_geo)
);

/*==============================================================*/
/* Table: h_ingesta                                             */
/*==============================================================*/
create table edw.h_ingesta (
   id_ubi_geo           int4                 not null,
   id_persona           int4                 not null,
   id_alimento          int4                 not null,
   id_tiempo_encuesta   int4                 not null,
   cantidad_personas    int2                 null default 1,
   consumo              float8               null,
   etl_fecha_carga      timestamp            null default current_timestamp,
   constraint pk_h_ingesta primary key (id_ubi_geo, id_alimento, id_persona, id_tiempo_encuesta)
);

alter table edw.h_ingesta
   add constraint fk_h_ingest_reference_d_alimen foreign key (id_alimento)
      references edw.d_alimentopreparado (id_alimento)
      on delete restrict on update restrict;

alter table edw.h_ingesta
   add constraint fk_h_ingest_reference_d_person foreign key (id_persona)
      references edw.d_persona (id_persona)
      on delete restrict on update restrict;

alter table edw.h_ingesta
   add constraint fk_h_ingest_reference_d_tiempo foreign key (id_tiempo_encuesta)
      references edw.d_tiempo (id_tiempo)
      on delete restrict on update restrict;

alter table edw.h_ingesta
   add constraint fk_h_ingest_reference_d_ubi_ge foreign key (id_ubi_geo)
      references edw.d_ubi_geo (id_ubi_geo)
      on delete restrict on update restrict;