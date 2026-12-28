# 🏥 Cadastro de Exames Médicos

Sistema desktop para cadastro e gerenciamento de informações de pacientes e seus exames médicos, desenvolvido em Delphi com interface gráfica VCL e banco de dados SQL Server.

## 📌 Sobre o projeto

O Cadastro de Exames Médicos é uma aplicação desktop desenvolvida com o objetivo de praticar e aplicar conceitos de programação orientada a objetos, desenvolvimento de aplicações Windows e integração com banco de dados relacional.

O sistema possui uma interface gráfica personalizada e permite registrar informações dos pacientes, consultar os registros e realizar operações de gerenciamento.

## 🚀 Tecnologias utilizadas

- **Delphi / Object Pascal** — Linguagem de programação.
- **VCL (Visual Component Library)** — Desenvolvimento da interface gráfica.
- **Microsoft SQL Server Express** — Banco de dados relacional.
- **ADO (ActiveX Data Objects)** — Conexão e comunicação com o banco de dados.
- **Git e GitHub** — Versionamento e controle do código-fonte.

## ⚙️ Funcionalidades

- Cadastro de pacientes.
- Registro de idade e gênero.
- Cadastro de endereço e celular.
- Registro do resultado do exame.
- Campo para observações.
- Listagem dos registros em uma grade (DBGrid).
- Exclusão de registros.
- Interface gráfica personalizada.

## 🖥️ Interface do sistema

O sistema possui uma interface visual personalizada, com cores, imagens e ícones relacionados à área médica.

## 🗄️ Banco de dados

O projeto utiliza o Microsoft SQL Server Express.

**Banco de dados:** `DB_ExamesMedicos`

**Tabela principal:** `Exames`

Os dados são armazenados em uma tabela relacional e acessados pela aplicação por meio de componentes ADO.

## 📁 Estrutura do projeto

```text
CadastroDeExamesMedicos/
│
├── img_cadastroMedico/
│   └── Imagens utilizadas na interface
│
├── CadastroDeExamesMedico.dpr
├── CadastroDeExamesMedico.dproj
├── CadastroDeExamesMedicos.pas
├── CadastroDeExamesMedicos.dfm
├── UDMConexao.pas
├── UDMConexao.dfm
└── README.md
```

## 🔧 Como executar

1. Clone este repositório.
2. Abra o projeto no Delphi.
3. Configure a conexão com o SQL Server Express no Data Module `UDMConexao`.
4. Certifique-se de que o banco de dados `DB_ExamesMedicos` e a tabela `Exames` estejam criados.
5. Compile e execute o projeto.

## 📚 Objetivo educacional

Este projeto faz parte dos estudos de desenvolvimento de software, com foco em:

- Programação orientada a objetos.
- Desenvolvimento desktop com Delphi.
- Manipulação de componentes VCL.
- Integração com banco de dados SQL Server.
- Operações CRUD.
- Versionamento de código com Git e GitHub.

## 📌 Status do projeto

🚧 Em desenvolvimento.

Novas funcionalidades e melhorias serão implementadas gradualmente.

---

Desenvolvido como projeto de estudos em Delphi / Object Pascal.

## 🖥️ Interface do sistema

<img width="1464" height="1820" alt="img_cadastroMedico" src="https://github.com/user-attachments/assets/612afa85-f502-40e6-bcc9-1981a6cf5682" />

