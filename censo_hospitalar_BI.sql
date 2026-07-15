-- ==========================================
-- PROJETO: ANÁLISE DE CENSO HOSPITALAR (BI)
-- Autor: Guilherme
-- ==========================================

-- 1. MODELAGEM DOS DADOS (One Big Table)
DROP TABLE IF EXISTS Censo_Hospitalar_BI;

CREATE TABLE Censo_Hospitalar_BI (
    ID_Internacao INTEGER PRIMARY KEY,
    Nome_Paciente VARCHAR(100),
    Idade_Paciente INTEGER,
    Sexo VARCHAR(10), 
    Nome_Setor VARCHAR(50),
    Capacidade_Leitos_Setor INTEGER,
    Data_Entrada DATE,
    Data_Alta DATE
);

-- 2. INSERÇÃO DE DADOS SIMULADOS
INSERT INTO Censo_Hospitalar_BI VALUES 
(1001, 'João Silva', 65, 'Masculino', 'UTI Adulto', 10, '2026-06-01', '2026-06-12'),
(1002, 'Maria Oliveira', 32, 'Feminino', 'Maternidade', 15, '2026-06-05', '2026-06-07'),
(1003, 'Carlos Souza', 45, 'Masculino', 'Enfermaria', 30, '2026-06-08', NULL),
(1004, 'Ana Costa', 28, 'Feminino', 'UTI Adulto', 10, '2026-06-10', '2026-06-15'),
(1005, 'Pedro Lucas', 8, 'Masculino', 'Pediatria', 20, '2026-06-12', '2026-06-14'),
(1006, 'Juliana Mendes', 4, 'Feminino', 'Pediatria', 20, '2026-06-15', NULL),
(1007, 'Fernanda Lima', 55, 'Feminino', 'Enfermaria', 30, '2026-06-18', '2026-06-25'),
(1008, 'Roberto Alves', 72, 'Masculino', 'UTI Adulto', 10, '2026-06-20', NULL),
(1009, 'Camila Rocha', 27, 'Feminino', 'Maternidade', 15, '2026-06-21', '2026-06-23'),
(1010, 'Beatriz Santos', 22, 'Feminino', 'Maternidade', 15, '2026-06-22', NULL),
(1011, 'Marcos Paulo', 33, 'Masculino', 'Enfermaria', 30, '2026-06-25', '2026-06-30'),
(1012, 'Helena Moraes', 81, 'Feminino', 'UTI Adulto', 10, '2026-06-28', '2026-07-05'),
(1013, 'Davi Lucca', 2, 'Masculino', 'Pediatria', 20, '2026-07-01', '2026-07-04'),
(1014, 'Sonia Pereira', 60, 'Feminino', 'Enfermaria', 30, '2026-07-02', NULL),
(1015, 'Rafael Gomes', 50, 'Masculino', 'Enfermaria', 30, '2026-07-05', '2026-07-10'),
(1016, 'Tiago Silva', 59, 'Masculino', 'UTI Adulto', 10, '2026-07-06', '2026-07-12'),
(1017, 'Laura Martins', 35, 'Feminino', 'Maternidade', 15, '2026-07-08', '2026-07-10'),
(1018, 'Alice Carvalho', 11, 'Feminino', 'Pediatria', 20, '2026-07-09', '2026-07-11'),
(1019, 'Renata Castro', 41, 'Feminino', 'Enfermaria', 30, '2026-07-10', '2026-07-13'),
(1020, 'Vera Lucia', 68, 'Feminino', 'UTI Adulto', 10, '2026-07-11', NULL),
(1021, 'Arthur Nogueira', 6, 'Masculino', 'Pediatria', 20, '2026-07-12', '2026-07-13'),
(1022, 'Patricia Dias', 30, 'Feminino', 'Maternidade', 15, '2026-07-12', '2026-07-14');

-- 3. ANÁLISE DE TEMPO MÉDIO DE PERMANÊNCIA (TMP)
SELECT 
    Nome_Setor,
    Sexo,
    COUNT(ID_Internacao) AS Total_Pacientes_Atendidos,
    ROUND(AVG(Idade_Paciente), 0) AS Idade_Media,
    ROUND(AVG(JULIANDAY(Data_Alta) - JULIANDAY(Data_Entrada)), 1) AS Tempo_Medio_Dias
FROM Censo_Hospitalar_BI
WHERE Data_Alta IS NOT NULL
GROUP BY Nome_Setor, Sexo
ORDER BY Nome_Setor, Sexo;