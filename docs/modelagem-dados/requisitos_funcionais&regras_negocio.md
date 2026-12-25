# Requisitos Funcionais

# Requisitos Funcionais

| ID | Nome | Descrição | Ator | Prioridade |
|----|------|-----------|------|------------|
| RF01 | Cadastrar paciente | O sistema deve permitir cadastrar um paciente com nome completo, data de nascimento, sexo, CPF, endereço (vinculado a um município), contato (opcional), município de nascimento (opcional), nome da mãe e nome da Agente de Saúde (ACS). | Profissional de Saúde Autorizado | Essencial |
| RF02 | Consultar paciente | O sistema deve permitir buscar e visualizar os dados cadastrais, endereço, contato e vínculos de um paciente. | Profissional de Saúde Autorizado / Equipe Reguladora | Essencial |
| RF03 | Atualizar paciente | O sistema deve permitir editar os dados cadastrais, endereço, contato e informações complementares de um paciente existente. | Profissional de Saúde Autorizado | Essencial |
| RF04 | Excluir paciente | O sistema deve permitir excluir logicamente o registro de um paciente do sistema. | Profissional de Saúde Autorizado / Administrador | Importante |
| RF05 | Cadastrar Profissional de Saúde | O sistema deve permitir o cadastro de profissionais de saúde com CPF, nome completo, data de nascimento, sexo, endereço, contato (e-mail obrigatório), registro(s) profissional(is) (sigla do conselho, UF e número de inscrição) e ocupação (CBO). | Administrador / Equipe Reguladora | Essencial |
| RF06 | Consultar Profissional de Saúde | O sistema deve permitir pesquisar e visualizar os dados pessoais, registros de conselho e ocupação (CBO) dos profissionais de saúde cadastrados. | Equipe Reguladora / Administrador | Essencial |
| RF07 | Atualizar Profissional de Saúde | O sistema deve permitir alterar dados pessoais, contato, endereço, ocupação (CBO) e gerenciar (adicionar ou editar) os registros profissionais vinculados a um profissional de saúde. | Administrador / Equipe Reguladora | Essencial |
| RF08 | Excluir Profissional de Saúde | O sistema deve permitir desativar ou excluir logicamente o cadastro de um profissional de saúde. | Administrador / Equipe Reguladora | Importante |
| RF09 | Cadastrar Membro da Equipe Reguladora | O sistema deve permitir cadastrar integrantes da equipe reguladora com CPF, nome completo, data de nascimento, sexo, endereço, contato (e-mail obrigatório), cargo e matrícula funcional. | Administrador | Essencial |
| RF10 | Consultar Membro da Equipe Reguladora | O sistema deve permitir buscar e visualizar os dados cadastrais, cargo e matrícula funcional dos membros da equipe reguladora. | Administrador / Equipe Reguladora | Essencial |
| RF11 | Atualizar Membro da Equipe Reguladora | O sistema deve permitir editar os dados cadastrais, contato, endereço, cargo e matrícula funcional de um integrante da equipe reguladora. | Administrador | Essencial |
| RF12 | Excluir Membro da Equipe Reguladora | O sistema deve permitir desativar ou excluir logicamente o cadastro de um membro da equipe reguladora. | Administrador | Importante |
| RF13 | Gerenciar Municípios | O sistema deve permitir manter (cadastrar, consultar, atualizar e excluir) a base de municípios com código IBGE, nome e UF para vínculo com endereços e naturalidade. | Administrador | Essencial |
| RF14 | Gerenciar Tabela CBO | O sistema deve permitir manter (cadastrar, consultar, atualizar e excluir) o catálogo da Classificação Brasileira de Ocupações (CBO) com código, título, código da família e nome da família. | Administrador | Essencial |

# Regras de Negócio

| ID | Regra | Requisitos relacionados |
|----|-------|-------------------------|
| RN01 | O CPF é obrigatório e único para qualquer registro de Pessoa (Paciente, Profissional de Saúde ou Equipe Reguladora). | RF01, RF05, RF09 |
| RN02 | O nome completo é obrigatório no ato do cadastro para qualquer perfil de Pessoa. | RF01, RF05, RF09 |
| RN03 | Para o perfil Paciente, os atributos data de nascimento e sexo são de preenchimento obrigatório no momento do cadastro. | RF01, RF03 |
| RN04 | Para os perfis Profissional de Saúde e Equipe Reguladora, os atributos data de nascimento e sexo são opcionais no cadastro inicial, permitindo um pré-cadastro simplificado apenas com CPF e nome completo. | RF05, RF09 |
| RN05 | Profissionais de Saúde e membros da Equipe Reguladora podem complementar seus dados opcionais (como data de nascimento, sexo, cargo e matrícula funcional) posteriormente, após o primeiro acesso ao sistema. | RF07, RF11 |
| RN06 | O cadastro de contato é opcional para todos os perfis de Pessoa (Paciente, Profissional de Saúde e Equipe Reguladora). | RF01, RF05, RF09 |
| RN07 | Caso um registro de contato seja incluído para uma pessoa, deve ser informado pelo menos um meio de contato: apenas telefone, apenas e-mail ou ambos. | RF01, RF03, RF05, RF07, RF09, RF11 |
| RN08 | Para habilitar o acesso ao sistema, é obrigatória a inclusão de um e-mail válido para os perfis de Profissional de Saúde e Equipe Reguladora. | RF05, RF07, RF09, RF11 |
| RN09 | O controle de acesso ao sistema é regido por quatro papéis principais: **Administrador** (responsável técnico/geral pelo sistema), **Gestor** (membro da Equipe Reguladora), **Regulador** (membro da Equipe Reguladora) e **Profissional de Saúde**. | RF01 a RF14 |
| RN10 | O **Administrador** é o responsável por cadastrar a pessoa que assumirá a gestão inicial do sistema (papel de Gestor/responsável). | RF09 |
| RN11 | Os membros da **Equipe Reguladora** subdividem-se operacionalmente nos papéis de **Gestor** e **Regulador**, sendo o **Gestor** o único perfil operacional autorizado a cadastrar e gerenciar os **Profissionais de Saúde** e os **Reguladores**. | RF05, RF07, RF08, RF09, RF11, RF12 |
| RN12 | O **Profissional de Saúde** possui acesso ao sistema com papel específico de Profissional de Saúde, não integrando a Equipe Reguladora e não possuindo permissão para cadastrar outros profissionais ou membros da regulação. | RF01, RF02, RF03, RF05 |
| RN13 | Para os integrantes da **Equipe Reguladora**, os atributos **cargo** e **matrícula funcional** são de preenchimento opcional (podendo ser informados no cadastro ou complementados posteriormente). | RF09, RF11 |
| RN14 | No cadastro de **Paciente**, o **nome da mãe** é de preenchimento obrigatório, enquanto o **nome do Agente Comunitário de Saúde (ACS)** responsável é opcional. | RF01, RF03 |
| RN15 | O cadastro de endereço é opcional para qualquer perfil de Pessoa; caso seja informado, cada pessoa pode possuir no máximo um único endereço vinculado. | RF01, RF03, RF05, RF07, RF09, RF11 |
| RN16 | Sempre que um endereço for cadastrado, é obrigatório o preenchimento de **logradouro**, **número**, **bairro** e o vínculo com um **município**, sendo opcionais os campos **complemento** e **CEP**. | RF01, RF03, RF05, RF07, RF09, RF11 |
| RN17 | O cadastro de **Paciente** exige obrigatoriamente o vínculo com um **município de nascimento** (naturalidade) previamente registrado na base do sistema. | RF01, RF03 |
| RN18 | Todo **Profissional de Saúde** deve possuir obrigatoriamente pelo menos um **registro profissional** cadastrado (podendo ter mais de um), contendo a **sigla do conselho**, a **UF** e o **número de inscrição**. | RF05, RF07 |
| RN19 | Todo **Profissional de Saúde** deve estar obrigatoriamente vinculado a pelo menos uma ocupação (podendo ter n-ocupações) da **Classificação Brasileira de Ocupações (CBO)** cadastrada no sistema. | RF05, RF07 |