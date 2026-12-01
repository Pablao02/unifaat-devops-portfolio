[![CI Aula 08](https://github.com/Pablao02/unifaat-devops-portfolio/actions/workflows/ci-aula08.yml/badge.svg)](https://github.com/Pablao02/unifaat-devops-portfolio/actions/workflows/ci-aula08.yml)

# TechNova — Portfólio DevOps

**Aluno:** Pablo Augusto Ramos Sobral
**RA:** 6325076
**Instituição:** Centro Universitário UniFAAT
**Disciplina:** DevOps
**Professor:** Alexandre Tavares
**Semestre:** 2026.2

---

## Sobre o projeto

Este repositório reúne atividades e projetos desenvolvidos durante a disciplina de DevOps, utilizando ferramentas de desenvolvimento, conteinerização, infraestrutura como código, serviços AWS e automação de processos.

O projeto TechNova demonstra a evolução desde os fundamentos de Git e Docker até a configuração de infraestrutura na AWS e a implementação de uma pipeline automatizada de testes e publicação de imagens.

## Tecnologias utilizadas

- Git e GitHub
- Docker e Docker Compose
- Terraform
- AWS VPC, EC2 e RDS
- Amazon S3 e DynamoDB
- Amazon ECR
- GitHub Actions
- Node.js e Express
- Kiro (inteligência artificial)

## Estrutura do portfólio

| Diretório | Conteúdo |
|---|---|
| `aula-01/` | Fundamentos de Git e Docker |
| `aula-02/` | Docker, conteinerização e organização de serviços |
| `aula-03/` | Terraform e gerenciamento de permissões IAM |
| `aula-04/` | Infraestrutura AWS, VPC, sub-redes, Security Groups e EC2 |
| `aula-05/` | Infraestrutura AWS com RDS PostgreSQL e estado remoto Terraform |
| `TA.md` | Roteiro técnico da apresentação final |

## Infraestrutura AWS

A infraestrutura desenvolvida com Terraform contempla:

- VPC com faixa `10.0.0.0/16`.
- Sub-rede pública para a instância EC2.
- Duas sub-redes privadas para o banco RDS.
- Internet Gateway e tabela de rotas.
- Security Groups para controle de acesso.
- Instância EC2 com Linux.
- Banco de dados PostgreSQL 15 no Amazon RDS.
- Backend remoto Terraform com S3 e bloqueio de estado via DynamoDB.

O banco RDS está configurado sem acesso público, permitindo conexões PostgreSQL por meio do Security Group da EC2.

## API TechNova

A aplicação backend está em um repositório separado:

**Repositório:** https://github.com/Pablao02/technova-api

A API utiliza Node.js e Express e possui:
- Endpoint principal `/`.
- Endpoint de saúde `/health`.
- Testes automatizados com Node.js Test Runner.
- Dockerfile para construção da imagem.
- Configuração para execução em container.

## Pipeline CI/CD

A automação utiliza GitHub Actions e está configurada no repositório da API.

Fluxo implementado:

1. Envio de alterações para a branch `main`.
2. Execução do workflow.
3. Configuração do Node.js.
4. Instalação das dependências.
5. Execução dos testes automatizados.
6. Configuração das credenciais temporárias AWS.
7. Login no Amazon ECR.
8. Construção da imagem Docker.
9. Publicação da imagem no ECR com a tag do commit e `latest`.

**Evidências:** https://github.com/Pablao02/technova-api/actions

A pipeline automatiza testes e publicação da imagem no ECR. A implantação automática na EC2 e estratégias Blue/Green ou Canary permanecem como evoluções futuras.

## Inteligência artificial aplicada ao DevOps

Foi utilizado o Kiro para revisar tecnicamente os arquivos Terraform da Aula 05.

A análise identificou 14 pontos de melhoria relacionados a segurança, configuração de rede, banco de dados e boas práticas de infraestrutura.

Entre os pontos destacados estão:
- Proteção de credenciais.
- Restrição de acesso SSH.
- Atualização de AMI.
- Proteção contra exclusão do RDS.
- Monitoramento da infraestrutura.

A utilização do Kiro foi realizada como análise assistida por IA, não como integração automatizada com Amazon Bedrock.

## Aprendizados

Durante o desenvolvimento foram praticados conceitos de:

- Versionamento e organização de código.
- Construção e execução de containers.
- Infraestrutura como código.
- Gerenciamento de redes e permissões na AWS.
- Provisionamento de recursos em nuvem.
- Estado remoto do Terraform.
- Testes automatizados.
- Integração contínua.
- Publicação de imagens Docker.
- Revisão técnica com inteligência artificial.

## Próximas evoluções

- Automatizar a implantação da aplicação na EC2.
- Implementar estratégias Blue/Green ou Canary.
- Criar mecanismos de rollback.
- Ampliar monitoramento e observabilidade.
- Integrar verificações de segurança à pipeline.
- Evoluir a utilização de IA nos processos DevOps.

---

**Projeto acadêmico desenvolvido na disciplina de DevOps — UniFAAT 2026.2.**
