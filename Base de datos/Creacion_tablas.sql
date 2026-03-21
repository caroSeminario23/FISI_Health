
CREATE TABLE Administrador
(
  id_administrador int         NOT NULL GENERATED ALWAYS AS IDENTITY UNIQUE,
  nombre1          varchar(50) NOT NULL,
  nombre2          varchar(50) NOT NULL,
  apellido1        varchar(50) NOT NULL,
  apellido2        varchar(50) NOT NULL,
  sexo             character   NOT NULL,
  doc_identidad    varchar(9)  NOT NULL UNIQUE,
  telefono         int         NOT NULL UNIQUE,
  id_usuario       int         NOT NULL UNIQUE,
  id_cargo         int         NOT NULL,
  PRIMARY KEY (id_administrador)
);

COMMENT ON COLUMN Administrador.sexo IS 'M o F';

CREATE TABLE Cargo
(
  id_cargo    int          NOT NULL GENERATED ALWAYS AS IDENTITY,
  nombre      varchar(50)  NOT NULL UNIQUE,
  descripcion varchar(150),
  PRIMARY KEY (id_cargo)
);

CREATE TABLE Dispositivo
(
  id_dispositivo int         NOT NULL GENERATED ALWAYS AS IDENTITY,
  n_serie        varchar(12) NOT NULL UNIQUE,
  activo         boolean     NOT NULL,
  PRIMARY KEY (id_dispositivo)
);

COMMENT ON COLUMN Dispositivo.n_serie IS 'mac';

CREATE TABLE Estudiante
(
  id_estudiante  int         NOT NULL GENERATED ALWAYS AS IDENTITY,
  nombre1        varchar(50) NOT NULL,
  nombre2        varchar(50) NOT NULL,
  apellido1      varchar(50) NOT NULL,
  apellido2      varchar(50) NOT NULL,
  sexo           character   NOT NULL,
  cod_estudiante varchar(8)  NOT NULL UNIQUE,
  telefono       varchar(9)  NOT NULL,
  id_usuario     int         NOT NULL,
  PRIMARY KEY (id_estudiante)
);

COMMENT ON COLUMN Estudiante.sexo IS 'M o F';

CREATE TABLE Evento
(
  id_evento           int         NOT NULL GENERATED ALWAYS AS IDENTITY,
  fec_identificacion  date        NOT NULL,
  hora_identificacion time        NOT NULL,
  pronostico          varchar(30) NOT NULL,
  fec_envio           date        NOT NULL,
  hora_envio          time        NOT NULL,
  id_monitoreo        int         NOT NULL UNIQUE,
  PRIMARY KEY (id_evento)
);

COMMENT ON COLUMN Evento.fec_envio IS 'a la clínica';

COMMENT ON COLUMN Evento.hora_envio IS 'a la clínica';

CREATE TABLE Evento_sintoma
(
  id_even_sint int NOT NULL GENERATED ALWAYS AS IDENTITY,
  id_evento    int NOT NULL,
  id_sintoma   int NOT NULL,
  PRIMARY KEY (id_even_sint)
);

CREATE TABLE Historial_dispositivo
(
  id_historial      int       NOT NULL GENERATED ALWAYS AS IDENTITY,
  fec_activacion    timestamp NOT NULL,
  fec_desactivacion timestamp,
  id_dispositivo    int       NOT NULL,
  id_estudiante     int       NOT NULL,
  PRIMARY KEY (id_historial)
);

CREATE TABLE Monitoreo
(
  id_monitoreo         int   NOT NULL GENERATED ALWAYS AS IDENTITY,
  fec_captura          date  NOT NULL,
  hora_captura         time  NOT NULL,
  geolocalización      point,
  temperatura_paciente float NOT NULL,
  o2_sangre            float NOT NULL,
  frecuencia_cardiaca  float NOT NULL,
  co2_ambiente         float NOT NULL,
  vocs_ambiente        float NOT NULL,
  temperatura_ambiente float NOT NULL,
  id_estudiante        int   NOT NULL,
  PRIMARY KEY (id_monitoreo)
);

CREATE TABLE Sintoma
(
  id_sintoma        int         NOT NULL GENERATED ALWAYS AS IDENTITY,
  nombre            varchar(30) NOT NULL UNIQUE,
  min_temperatura   float      ,
  max_temperatura   float      ,
  min_o2_sangre     float      ,
  max_o2_sangre     float      ,
  min_frec_cardiaca float      ,
  max_frec_cardiaca float      ,
  PRIMARY KEY (id_sintoma)
);

CREATE TABLE Tipo_usuario
(
  id_tipo_usuario int          NOT NULL GENERATED ALWAYS AS IDENTITY,
  nombre          varchar(50)  NOT NULL UNIQUE,
  descripcion     varchar(150),
  PRIMARY KEY (id_tipo_usuario)
);

CREATE TABLE Usuario
(
  id_usuario      int          NOT NULL GENERATED ALWAYS AS IDENTITY,
  email           varchar(150) NOT NULL,
  contrasenia     varchar(60)  NOT NULL,
  id_tipo_usuario int          NOT NULL,
  PRIMARY KEY (id_usuario)
);

ALTER TABLE Estudiante
  ADD CONSTRAINT FK_Usuario_TO_Estudiante
    FOREIGN KEY (id_usuario)
    REFERENCES Usuario (id_usuario);

ALTER TABLE Administrador
  ADD CONSTRAINT FK_Usuario_TO_Administrador
    FOREIGN KEY (id_usuario)
    REFERENCES Usuario (id_usuario);

ALTER TABLE Usuario
  ADD CONSTRAINT FK_Tipo_usuario_TO_Usuario
    FOREIGN KEY (id_tipo_usuario)
    REFERENCES Tipo_usuario (id_tipo_usuario);

ALTER TABLE Administrador
  ADD CONSTRAINT FK_Cargo_TO_Administrador
    FOREIGN KEY (id_cargo)
    REFERENCES Cargo (id_cargo);

ALTER TABLE Monitoreo
  ADD CONSTRAINT FK_Estudiante_TO_Monitoreo
    FOREIGN KEY (id_estudiante)
    REFERENCES Estudiante (id_estudiante);

ALTER TABLE Evento
  ADD CONSTRAINT FK_Monitoreo_TO_Evento
    FOREIGN KEY (id_monitoreo)
    REFERENCES Monitoreo (id_monitoreo);

ALTER TABLE Historial_dispositivo
  ADD CONSTRAINT FK_Dispositivo_TO_Historial_dispositivo
    FOREIGN KEY (id_dispositivo)
    REFERENCES Dispositivo (id_dispositivo);

ALTER TABLE Historial_dispositivo
  ADD CONSTRAINT FK_Estudiante_TO_Historial_dispositivo
    FOREIGN KEY (id_estudiante)
    REFERENCES Estudiante (id_estudiante);

ALTER TABLE Evento_sintoma
  ADD CONSTRAINT FK_Evento_TO_Evento_sintoma
    FOREIGN KEY (id_evento)
    REFERENCES Evento (id_evento);

ALTER TABLE Evento_sintoma
  ADD CONSTRAINT FK_Sintoma_TO_Evento_sintoma
    FOREIGN KEY (id_sintoma)
    REFERENCES Sintoma (id_sintoma);
