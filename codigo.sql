create database cadastro_alunos;

use cadastro_alunos;

CREATE TABLE if not exists alunos(
  nome varchar(100) primary key,
  sexo enum('M', 'F') not null,
  idade int not null,
  turma varchar(20) not null,
  materia_favorita varchar(30) not null,
  come_na_escola varchar(50) not null
);

select * from alunos;