-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: cadastro_alunos
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `alunos`
--

DROP TABLE IF EXISTS `alunos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alunos` (
  `nome` varchar(100) NOT NULL,
  `sexo` enum('M','F') NOT NULL,
  `idade` int NOT NULL,
  `turma` varchar(20) NOT NULL,
  `materia_favorita` varchar(50) NOT NULL,
  `meio_transporte` varchar(30) NOT NULL,
  `come_na_escola` varchar(50) NOT NULL,
  PRIMARY KEY (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alunos`
--

LOCK TABLES `alunos` WRITE;
/*!40000 ALTER TABLE `alunos` DISABLE KEYS */;
INSERT INTO `alunos` VALUES ('Amanda Alves','F',17,'3B','Língua Inglesa','Ônibus','Sim'),('Ana Clara Lima de Melo ','F',17,'3A','Língua Inglesa','Carro','Sim'),('Bianca Kobayashi','F',18,'3B','Língua Portuguesa','A pé','Sim'),('Bruno Ribeiro Jacob ','M',18,'3B','Matemática','Van','Não'),('David Tiburcio da Silva','M',17,'3TDS','Educação  Física','Ônibus','Sim'),('Eduardo Klen Soares Borges','M',17,'3TDS','Matemática','Ônibus','Sim'),('Eduardo Montanha Santos','M',18,'3TDS','Nenhuma','A pé','Sim'),('Felipe Lira de Oliveira','M',17,'3TDS','Matemática','Bicicleta','Sim'),('Gabriela Catarino Correia','F',17,'3B','Língua Portuguesa','Van','Sim'),('Gabrielly Camargo Pereira','F',19,'3TDS','Nenhuma','A pé','Sim'),('Gregory Elias de Almeida','M',17,'3TDS','Educação Física','A pé','Sim'),('Guilherme Onaya Milozo','M',17,'3A','Arte','A pé','Sim'),('Gustavo Alves dos Santos','M',17,'3TDS','Matemática','Ônibus','Não'),('Gustavo Oliveira','M',18,'3TDS','Sociologia','Ônibus','Sim'),('Joao Pedro da Silva','M',18,'3B','Matemática','Ônibus','Sim'),('João Pedro Kudlake','M',17,'3TDS','Matemática','A pé','Não'),('João Victor Bernardo Pires','M',17,'3TDS','Educação Física','A pé','Sim'),('Joaquim Custódio Neto','M',19,'3TDS','Matérias Desenvolvimentos de Sistema','A pé','Sim'),('José Henrique Zanata Krais','M',17,'3TDS','Geografia','Bicicleta','Não'),('Kauã Gabriel','M',17,'3A','História','Moto','Não'),('Ketly Yasmim Andrade Taverni ','F',16,'3B','Educação Física','A pé','Sim'),('Leonardo Dos Santos','M',17,'3A','Matemática','Ônibus','Sim'),('Lucas Fabricío Ferraz Barros','M',18,'3TDS','Computação Gráfica','Ônibus','Sim'),('Luis Felipe Alves De Aguiar','M',16,'3B','Educação Física','A pé','Não'),('Luiz Otávio Torres Pereira','M',18,'3B','Educação Física','Carro','Sim'),('Maicon Carolino Campos','M',19,'3TDS','Análise e Projeto de sistema','Moto','Não'),('Manuela Gabrigna Queiroz','F',17,'3B','Educação Física','Carro','Sim'),('Manuella Harumi de Oliveira','F',17,'3A','Língua Portuguesa','Carro','Não'),('Marcos Vinícius Meneghin da Silva','M',18,'3B','Matemática','Carro','Não'),('Matheus Gonçalves Fernandes','M',18,'3TDS','História','Ônibus','Sim'),('Matheus Konatsu','M',17,'3B','Matemática','A pé','Sim'),('Pedro Ursi','M',17,'3A','Matemática','A pé','Sim'),('Pedro Vinicios Alves de Araújo','M',18,'3B','Projeto de Vida','Bicicleta','Não'),('Pietro Welington Azevedo de Moraes','M',18,'3A','Educação Física','A pé','Sim'),('Rafael Cardoso','M',17,'3B','Língua Portuguesa','Moto','Sim'),('Rafael Goiz De Moraes','M',17,'3A','Língua Portuguesa','A pé','Não'),('Rafaela Ferreira Lauriano','F',17,'3B','Projeto de Vida','A pé','Não'),('Vinícius De Moraes Oliveira Vidal','M',17,'3TDS','Matemática','Carro','Sim');
/*!40000 ALTER TABLE `alunos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-09-03  8:12:03
