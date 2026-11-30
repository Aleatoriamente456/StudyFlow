-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 30/11/2026 às 21:13
-- Versão do servidor: 8.4.7
-- Versão do PHP: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `studyflow`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `avaliacao`
--

DROP TABLE IF EXISTS `avaliacao`;
CREATE TABLE IF NOT EXISTS `avaliacao` (
  `idavaliacao` int NOT NULL AUTO_INCREMENT,
  `idusuario` int DEFAULT NULL,
  `nota_desempenho` float DEFAULT NULL,
  `metodologia` varchar(45) DEFAULT NULL,
  `materia` varchar(80) DEFAULT NULL,
  `data_avaliacao` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idavaliacao`),
  KEY `idusuario_idx` (`idusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `item_rotina`
--

DROP TABLE IF EXISTS `item_rotina`;
CREATE TABLE IF NOT EXISTS `item_rotina` (
  `id_item` int NOT NULL AUTO_INCREMENT,
  `id_rotina` int DEFAULT NULL,
  `descricao_item` text,
  PRIMARY KEY (`id_item`),
  KEY `id_rotina_idx` (`id_rotina`)
) ENGINE=InnoDB AUTO_INCREMENT=214 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `material_estudo`
--

DROP TABLE IF EXISTS `material_estudo`;
CREATE TABLE IF NOT EXISTS `material_estudo` (
  `idmaterial_estudo` int NOT NULL AUTO_INCREMENT,
  `idusuario` int DEFAULT NULL,
  `nome_arquivo` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `tipo_arquivo` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `arquivo` blob,
  PRIMARY KEY (`idmaterial_estudo`),
  KEY `idusuario_idx` (`idusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `metodologia`
--

DROP TABLE IF EXISTS `metodologia`;
CREATE TABLE IF NOT EXISTS `metodologia` (
  `idmetodologia` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `descricao` varchar(500) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`idmetodologia`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `metodologia`
--

INSERT INTO `metodologia` (`idmetodologia`, `nome`, `descricao`) VALUES
(1, 'Feynman', 'Use esta técnica após estudar um conteúdo para testar seu real entendimento antes de avançar na rotina: 1) Escolha um tópico estudado; 2) Escreva tudo o que aprendeu usando linguagem simples, como se ensinasse a um iniciante; 3) Identifique falhas ou travas na sua explicação e volte ao material para corrigi-las; 4) Leia seu resumo em voz alta — se soar confuso ou complexo demais, repita a revisão até dominar o conceito com clareza.'),
(2, 'SQ3R', 'Aplique este roteiro em cinco passos sempre que sua rotina exigir leitura densa: 1) Explorar (Survey): faça uma leitura rápida de títulos e resumos para ter visão geral; 2) Questionar (Question): crie perguntas sobre o que precisa aprender; 3) Ler (Read): leia ativamente buscando responder às suas perguntas; 4) Recitar (Recite): feche o material e explique as respostas com suas palavras; 5) Revisar (Review): retome as perguntas e anotações periodicamente para fixar a longo prazo.'),
(3, 'Pomodoro', 'Utilize este método para organizar a execução diária das tarefas e evitar o esgotamento mental: 1) Defina uma única tarefa de estudo e elimine distrações; 2) Estude com foco total por 25 minutos ininterruptos; 3) Faça uma pausa obrigatória de 5 minutos para descansar a mente; 4) Repita o ciclo e, ao completar quatro blocos de foco, faça um intervalo maior de 15 a 30 minutos antes de iniciar a próxima rodada de estudos.');

-- --------------------------------------------------------

--
-- Estrutura para tabela `preferencias`
--

DROP TABLE IF EXISTS `preferencias`;
CREATE TABLE IF NOT EXISTS `preferencias` (
  `idpreferencias` int NOT NULL AUTO_INCREMENT,
  `horasdisponiveis` int DEFAULT NULL,
  `diasdisponiveis` varchar(120) DEFAULT NULL,
  `metas` text,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`idpreferencias`),
  KEY `idusuarioprefs_idx` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `progresso`
--

DROP TABLE IF EXISTS `progresso`;
CREATE TABLE IF NOT EXISTS `progresso` (
  `idprogresso` int NOT NULL AUTO_INCREMENT,
  `idusuario` int DEFAULT NULL,
  `atividadesconcluidas` int DEFAULT NULL,
  `desempenho` float DEFAULT NULL,
  PRIMARY KEY (`idprogresso`),
  KEY `idusuario_idx` (`idusuario`),
  KEY `idusuarioprog_idx` (`idusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `rotina`
--

DROP TABLE IF EXISTS `rotina`;
CREATE TABLE IF NOT EXISTS `rotina` (
  `idrotina` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int DEFAULT NULL,
  `metodologia` int DEFAULT NULL,
  `preferencia` int DEFAULT NULL,
  `material` int DEFAULT NULL,
  PRIMARY KEY (`idrotina`),
  KEY `idusuario_idx` (`usuario_id`),
  KEY `metodologia_idx` (`metodologia`),
  KEY `preferencia_idx` (`preferencia`),
  KEY `material_idx` (`material`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarioperfil`
--

DROP TABLE IF EXISTS `usuarioperfil`;
CREATE TABLE IF NOT EXISTS `usuarioperfil` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `nome` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `senha` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `avaliacao`
--
ALTER TABLE `avaliacao`
  ADD CONSTRAINT `idusuario` FOREIGN KEY (`idusuario`) REFERENCES `usuarioperfil` (`id`);

--
-- Restrições para tabelas `item_rotina`
--
ALTER TABLE `item_rotina`
  ADD CONSTRAINT `id_rotina` FOREIGN KEY (`id_rotina`) REFERENCES `rotina` (`idrotina`);

--
-- Restrições para tabelas `material_estudo`
--
ALTER TABLE `material_estudo`
  ADD CONSTRAINT `idusuar` FOREIGN KEY (`idusuario`) REFERENCES `usuarioperfil` (`id`);

--
-- Restrições para tabelas `preferencias`
--
ALTER TABLE `preferencias`
  ADD CONSTRAINT `idusuarioprefs` FOREIGN KEY (`id_usuario`) REFERENCES `usuarioperfil` (`id`);

--
-- Restrições para tabelas `progresso`
--
ALTER TABLE `progresso`
  ADD CONSTRAINT `idusuarioprog` FOREIGN KEY (`idusuario`) REFERENCES `usuarioperfil` (`id`);

--
-- Restrições para tabelas `rotina`
--
ALTER TABLE `rotina`
  ADD CONSTRAINT `idusuariorot` FOREIGN KEY (`usuario_id`) REFERENCES `usuarioperfil` (`id`),
  ADD CONSTRAINT `material` FOREIGN KEY (`material`) REFERENCES `material_estudo` (`idmaterial_estudo`),
  ADD CONSTRAINT `metodologia` FOREIGN KEY (`metodologia`) REFERENCES `metodologia` (`idmetodologia`),
  ADD CONSTRAINT `preferencia` FOREIGN KEY (`preferencia`) REFERENCES `preferencias` (`idpreferencias`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
