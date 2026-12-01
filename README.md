# 🏥 Banco de Dados Hospitalar

Banco de dados relacional fictício de um hospital, feito em **MySQL**. Cobre funcionários, pacientes, internações, leitos, banco de sangue, prontuários, consultas e procedimentos.

## 🕵️‍♀️ O que o banco contém

- **Pessoal:** `Funcionarios` (com especializações `Medicos`, `Enfermeiros` e `Atendente`) e `Setor`, que tem um funcionário como gestor.
- **Estrutura física:** `Sala`, `Ala`, `Leito`, `UTI_adulto` e `UTI_pediatrica`.
- **Pacientes:** `Paciente`, `Acompanhante`, `Doenca` e `Restricao` (alergias, dietas etc.), ligadas por tabelas associativas.
- **Atendimento:** `Consulta`, `Internacao`, `Prontuario`, `Receita`, `Exames` e `Procedimento`.
- **Banco de sangue:** estoque por tipo sanguíneo e registro de `Transfusao`.

## 🗺️ Diagrama

![Diagrama Entidade-Relacionamento (DER)](assets/der_hospital.png)

## 😊 Como usar

1. Abra o MySQL Workbench (ou outro cliente MySQL).
2. Execute o arquivo `hospital.sql`. Ele cria o banco, as tabelas e insere dados de exemplo.
3. Teste com consultas, por exemplo:

```sql
SELECT nome, convenio FROM Paciente;
```

## 👩‍💻 Tecnologias

SQL · MySQL · Modelagem relacional
