-- FUTGROWTH · tablas obtenidas del modelo entidad-correspondencia simplificado
-- Entidades del catálogo
create table posicion (
  id_posicion bigint generated always as identity primary key,
  nombre text not null,
  demandas text
);
create table objetivo_mejora (
  id_objetivo bigint generated always as identity primary key,
  nombre text not null
);
create table lesion (
  id_lesion bigint generated always as identity primary key,
  nombre text not null,
  zona_corporal text,
  tipo text
);
create table ejercicio (
  id_ejercicio bigint generated always as identity primary key,
  nombre text not null,
  grupo_muscular text,
  material text,
  edad_minima integer check (edad_minima >= 0),
  url_video text
);

-- Jugador (juega en, 1:n -> regla 4)
create table usuario (
  id_usuario bigint generated always as identity primary key,
  nombre text not null,
  email text not null unique,
  fecha_nacimiento date,
  sexo text,
  peso_kg numeric(5,1) check (peso_kg > 0),
  altura_cm numeric(5,1) check (altura_cm > 0),
  pie_dominante text,
  nivel text,
  id_posicion bigint not null references posicion (id_posicion)
);

-- Entrenamiento (recibe, se divide en, usa, incluye: 1:n -> regla 4)
create table plan (
  id_plan bigint generated always as identity primary key,
  fecha_inicio date,
  fecha_fin date,
  fase_temporada text,
  estado text,
  id_usuario bigint not null references usuario (id_usuario) on delete cascade
);
create table sesion (
  id_sesion bigint generated always as identity primary key,
  id_plan bigint not null references plan (id_plan) on delete cascade,
  fecha date,
  dia_respecto_partido integer,
  completada boolean not null default false,
  rpe_objetivo_sesion numeric(3,1) check (rpe_objetivo_sesion between 0 and 10)
);
create table tareas (
  id_tarea bigint generated always as identity primary key,
  id_ejercicio bigint not null references ejercicio (id_ejercicio),
  id_sesion bigint not null references sesion (id_sesion) on delete cascade,
  orden integer,
  series integer check (series > 0),
  repeticiones integer check (repeticiones > 0),
  carga_real_kg numeric(6,2) check (carga_real_kg >= 0),
  tiempo_ejecucion integer check (tiempo_ejecucion >= 0),
  descanso_s integer check (descanso_s >= 0),
  parametro_elegible text check (parametro_elegible in ('encoder', 'RIR', 'RPE'))
);

-- Parámetros (tiene, 1:1: la clave ajena va en el lado obligatorio; unique = como máximo uno por tarea)
create table parametros_encoder (
  id_parametro_encoder bigint generated always as identity primary key,
  id_tarea bigint not null unique references tareas (id_tarea) on delete cascade,
  v_minima numeric(4,2) check (v_minima > 0),
  v_maxima numeric(4,2) check (v_maxima > 0),
  check (v_minima <= v_maxima)
);
create table parametros_rir (
  id_parametro_rir bigint generated always as identity primary key,
  id_tarea bigint not null unique references tareas (id_tarea) on delete cascade,
  rir_objetivo integer check (rir_objetivo between 0 and 10)
);
create table parametros_rpe (
  id_parametro_rpe bigint generated always as identity primary key,
  id_tarea bigint not null unique references tareas (id_tarea) on delete cascade,
  rpe_objetivo numeric(3,1) check (rpe_objetivo between 0 and 10)
);

-- Correspondencias m:n (regla 6)
create table persigue (
  id_objetivo bigint not null references objetivo_mejora (id_objetivo) on delete cascade,
  id_usuario bigint not null references usuario (id_usuario) on delete cascade,
  primary key (id_objetivo, id_usuario)
);
create table sufre (
  id_lesion bigint not null references lesion (id_lesion) on delete cascade,
  id_usuario bigint not null references usuario (id_usuario) on delete cascade,
  fecha_ultima date,
  gravedad text,
  recurrente boolean,
  estado text,
  primary key (id_lesion, id_usuario)
);
create table recomendado_para (
  id_posicion bigint not null references posicion (id_posicion) on delete cascade,
  id_tarea bigint not null references tareas (id_tarea) on delete cascade,
  grupo_muscular text,
  primary key (id_posicion, id_tarea)
);
create table desarrolla (
  id_objetivo bigint not null references objetivo_mejora (id_objetivo) on delete cascade,
  id_tarea bigint not null references tareas (id_tarea) on delete cascade,
  grupo_muscular text,
  primary key (id_objetivo, id_tarea)
);
create table previene_mejora (
  id_lesion bigint not null references lesion (id_lesion) on delete cascade,
  id_tarea bigint not null references tareas (id_tarea) on delete cascade,
  grupo_muscular text,
  primary key (id_lesion, id_tarea)
);

-- Índices en las claves ajenas
create index on usuario (id_posicion);
create index on plan (id_usuario);
create index on sesion (id_plan);
create index on tareas (id_ejercicio);
create index on tareas (id_sesion);
create index on persigue (id_usuario);
create index on sufre (id_usuario);
create index on recomendado_para (id_tarea);
create index on desarrolla (id_tarea);
create index on previene_mejora (id_tarea);

-- Seguridad por filas activada en todas las tablas
alter table posicion enable row level security;
alter table objetivo_mejora enable row level security;
alter table lesion enable row level security;
alter table ejercicio enable row level security;
alter table usuario enable row level security;
alter table plan enable row level security;
alter table sesion enable row level security;
alter table tareas enable row level security;
alter table parametros_encoder enable row level security;
alter table parametros_rir enable row level security;
alter table parametros_rpe enable row level security;
alter table persigue enable row level security;
alter table sufre enable row level security;
alter table recomendado_para enable row level security;
alter table desarrolla enable row level security;
alter table previene_mejora enable row level security;
