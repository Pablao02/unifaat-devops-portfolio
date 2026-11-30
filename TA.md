# TA.md — Apresentação Final DevOps
## Projeto TechNova — UniFAAT 2026.2

**Aluno:** Pablo Augusto Ramos Sobral
**RA:** 6325076
**Disciplina:** DevOps
**Professor:** Alexandre Tavares

---

## 1. Visão geral

O TechNova é um projeto desenvolvido durante a disciplina de DevOps para aplicar práticas de infraestrutura como código, conteinerização, automação de testes e integração contínua.

O portfólio principal reúne atividades das Aulas 01 a 05. A API está organizada em um repositório separado.

**Repositórios:**
- Portfólio: https://github.com/Pablao02/unifaat-devops-portfolio
- API: https://github.com/Pablao02/technova-api
- GitHub Actions: https://github.com/Pablao02/technova-api/actions

## 2. Arquitetura e tecnologias

| Tecnologia | Aplicação |
|---|---|
| Git e GitHub | Versionamento |
| Docker | Conteinerização da API |
| Docker Compose | Organização de serviços |
| Terraform | Infraestrutura como código |
| AWS VPC | Isolamento de rede |
| Amazon EC2 | Instância da aplicação |
| Amazon RDS | Banco PostgreSQL |
| Amazon S3 | Estado remoto Terraform |
| DynamoDB | Lock do estado Terraform |
| GitHub Actions | Automação de testes e publicação |
| Amazon ECR | Armazenamento de imagens Docker |
| Kiro | Revisão técnica com IA |

### Infraestrutura AWS

A configuração Terraform da Aula 05 contempla:
- VPC `10.0.0.0/16`.
- Sub-rede pública para EC2.
- Duas sub-redes privadas para RDS.
- Internet Gateway e tabela de rotas pública.
- Security Groups separados para EC2 e RDS.
- Instância EC2 `t2.micro`.
- Banco PostgreSQL 15 no RDS.
- Backend remoto S3 com criptografia e bloqueio de estado via DynamoDB.

O RDS está configurado como não público. Seu Security Group permite conexões PostgreSQL somente a partir do Security Group da EC2.

## 3. Pipeline CI/CD

A automação foi implementada no repositório `technova-api`, utilizando GitHub Actions.

### Fluxo implementado

1. Envio de código para a branch `main`.
2. GitHub Actions inicia o workflow.
3. Configuração do Node.js.
4. Instalação das dependências com `npm ci`.
5. Execução dos testes automatizados com `npm test`.
6. Configuração das credenciais temporárias da AWS.
7. Login no Amazon ECR.
8. Construção da imagem Docker.
9. Publicação da imagem no ECR com a tag do commit e a tag `latest`.

Em eventos de Pull Request, os testes são executados, mas a publicação no ECR não acontece.

### Evidências

- Testes automatizados executados com sucesso.
- Workflow do GitHub Actions concluído com sucesso.
- Imagem Docker publicada no Amazon ECR.
- Tags `latest` e identificador do commit verificadas no ECR.

**Limitação:** a pipeline chega até a publicação da imagem no ECR. A implantação automática da imagem na EC2, Blue/Green, Canary e rollback ainda não foram implementados.

## 4. Demonstração da pipeline

1. Abrir o repositório `technova-api`.
2. Mostrar `.github/workflows/ci.yml`.
3. Explicar instalação, testes e publicação.
4. Abrir a aba Actions e mostrar uma execução bem-sucedida.
5. Abrir o Amazon ECR e mostrar a imagem publicada.

**Explicação:**

"A cada atualização enviada para a branch principal, o GitHub Actions executa os testes, constrói a imagem Docker e publica essa imagem no Amazon ECR. Assim, automatizamos a validação e a distribuição do artefato."

## 5. Inteligência artificial aplicada ao DevOps

Foi utilizado o Kiro para realizar uma revisão técnica da infraestrutura Terraform da Aula 05.

A ferramenta recebeu os arquivos do projeto e um prompt solicitando uma análise de segurança, boas práticas e possíveis problemas de configuração.

### Resultado

O Kiro identificou 14 pontos de melhoria, organizados por prioridade.

Entre os principais:
- Senha do banco armazenada em texto no arquivo local de variáveis.
- Acesso SSH liberado para `0.0.0.0/0`.
- AMI da EC2 fixada por identificador.
- RDS sem proteção contra exclusão.
- Ausência de algumas configurações de monitoramento.

A ferramenta também identificou pontos positivos, como o RDS em sub-redes privadas e a restrição de acesso ao banco pelo Security Group da EC2.

### Benefícios

- Identificação preventiva de riscos.
- Apoio à revisão de infraestrutura como código.
- Sugestões de melhorias de segurança.
- Maior compreensão das configurações AWS.

**Limitação:** essa demonstração corresponde a uma análise assistida por IA com Kiro. Não representa um agente Bedrock integrado automaticamente à pipeline.

## 6. Aprendizados e evolução

Durante o desenvolvimento foram trabalhados:
- Versionamento com Git e GitHub.
- Construção e execução de imagens Docker.
- Organização de aplicações e serviços.
- Infraestrutura como código com Terraform.
- Configuração de redes e permissões na AWS.
- Provisionamento de EC2 e RDS.
- Gerenciamento de estado remoto.
- Testes automatizados.
- Integração contínua com GitHub Actions.
- Publicação de imagens no Amazon ECR.
- Uso de IA para revisão técnica.

### Maior desafio

Um dos maiores desafios foi integrar as ferramentas e serviços, especialmente a configuração das credenciais temporárias da AWS, o acesso ao ECR e a automação da publicação das imagens.

### O que faria diferente?

Organizaria desde o início uma estrutura mais modular, com ambientes separados, variáveis bem definidas e validações de segurança automatizadas. Também planejaria antecipadamente a implantação contínua e as estratégias de rollback.

## 7. Próximos passos

- Automatizar a atualização da aplicação na EC2.
- Implementar Blue/Green ou Canary.
- Criar mecanismo de rollback.
- Integrar análise de segurança ao pipeline.
- Evoluir a utilização de IA para uma integração automatizada.
- Ampliar monitoramento e observabilidade.

## 8. Roteiro da demonstração

| Etapa | Demonstração |
|---|---|
| 1 | Apresentar o repositório principal |
| 2 | Mostrar a infraestrutura Terraform |
| 3 | Mostrar Dockerfile e testes da API |
| 4 | Apresentar execução verde no GitHub Actions |
| 5 | Mostrar imagem publicada no ECR |
| 6 | Apresentar relatório de revisão do Kiro |
| 7 | Explicar aprendizados e próximos passos |

**Plano de contingência:** se a sessão AWS Learner Lab expirar, utilizar capturas de tela e evidências previamente salvas do GitHub Actions e ECR.

## 9. Encerramento

O projeto TechNova permitiu colocar em prática conceitos de DevOps, conectando desenvolvimento, infraestrutura, automação e inteligência artificial.

A principal evolução foi sair de uma aplicação executada localmente para um fluxo automatizado de testes, construção de imagens e publicação na AWS.

O projeto demonstrou a importância de segurança, versionamento, automação e melhoria contínua no desenvolvimento de software.
