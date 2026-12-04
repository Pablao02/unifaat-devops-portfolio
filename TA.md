# TA.md — Apresentação Final DevOps
## Projeto TechNova — UniFAAT 2026.2

**Aluno:** Pablo Augusto Ramos Sobral  
**RA:** 6325076  
**Disciplina:** DevOps  
**Professor:** Alexandre Tavares

---

## 1. Visão geral

O TechNova é um projeto desenvolvido durante a disciplina de DevOps com o objetivo de aplicar práticas de infraestrutura como código, conteinerização, automação de testes, integração contínua e utilização de inteligência artificial no desenvolvimento e na operação de software.

O portfólio principal reúne atividades desenvolvidas ao longo das Aulas 01 a 08. A API está organizada em um repositório independente.

**Repositórios:**
- Portfólio: https://github.com/Pablao02/unifaat-devops-portfolio
- API: https://github.com/Pablao02/technova-api
- GitHub Actions: https://github.com/Pablao02/technova-api/actions

## 2. Arquitetura e tecnologias

| Tecnologia | Aplicação |
|---|---|
| Git e GitHub | Versionamento e colaboração |
| Node.js e Express | Desenvolvimento da API |
| Docker | Conteinerização da aplicação |
| Docker Compose | Organização dos serviços |
| Terraform | Infraestrutura como código |
| AWS VPC | Organização e isolamento da rede |
| Amazon EC2 | Infraestrutura prevista para execução da aplicação |
| Amazon RDS | Banco de dados PostgreSQL |
| Amazon S3 | Armazenamento previsto para estado remoto Terraform |
| DynamoDB | Bloqueio previsto do estado Terraform |
| GitHub Actions | Automação de testes e publicação |
| Amazon ECR | Armazenamento das imagens Docker |
| Kiro | Revisão técnica assistida por IA |

### Infraestrutura AWS

A configuração Terraform da Aula 05 define os seguintes recursos:

- VPC com endereço `10.0.0.0/16`.
- Sub-rede pública para a EC2.
- Duas sub-redes privadas para o RDS.
- Internet Gateway e tabela de rotas pública.
- Security Groups separados para EC2 e RDS.
- Instância EC2 do tipo `t2.micro`.
- Banco PostgreSQL 15 no RDS.
- Backend remoto S3 com criptografia e bloqueio de estado via DynamoDB.

O código também define o RDS como não público, permitindo conexões PostgreSQL somente a partir do Security Group da EC2.

**Situação da infraestrutura:** os arquivos Terraform estão presentes no portfólio. Entretanto, na validação final, o bucket S3 configurado no backend não foi localizado na conta AWS ativa do Learner Lab. Por isso, não foi possível confirmar o estado remoto nem comprovar a disponibilidade atual da EC2 e do RDS.

## 3. Pipeline CI/CD

A automação foi implementada no repositório `technova-api`, utilizando GitHub Actions.

### Fluxo implementado

1. Envio de código para a branch `main`.
2. Inicialização automática do GitHub Actions.
3. Configuração do ambiente Node.js.
4. Instalação das dependências com `npm ci`.
5. Execução dos testes automatizados com `npm test`.
6. Configuração das credenciais temporárias da AWS.
7. Login no Amazon ECR.
8. Construção da imagem Docker.
9. Publicação da imagem no ECR com a identificação do commit e a tag `latest`.

Em eventos de Pull Request, os testes são executados, mas a publicação no ECR não acontece.

### Evidências da implementação

- Execução bem-sucedida dos testes automatizados.
- Workflow do GitHub Actions concluído com sucesso.
- Construção da imagem Docker.
- Publicação confirmada no Amazon ECR.
- Tags `latest` e identificador do commit verificadas no repositório ECR.
- Imagem publicada com aproximadamente 64,86 MB.

**Limitações:** a pipeline está implementada até a publicação da imagem no ECR. A implantação automática da aplicação na EC2, Blue/Green, Canary e rollback ainda não foram implementados.

As credenciais utilizadas no Learner Lab são temporárias e precisam ser renovadas quando expiram. Essa característica também precisa ser considerada na manutenção da automação.

## 4. Demonstração da pipeline

1. Abrir o repositório `technova-api`.
2. Mostrar o arquivo `.github/workflows/ci.yml`.
3. Explicar a instalação das dependências e a execução dos testes.
4. Abrir a aba Actions e apresentar uma execução bem-sucedida.
5. Mostrar a construção e publicação da imagem Docker.
6. Abrir o Amazon ECR e apresentar as imagens publicadas.

**Explicação da demonstração:**

"A cada atualização enviada para a branch principal, o GitHub Actions executa os testes automatizados, constrói a imagem Docker e publica essa imagem no Amazon ECR. Dessa forma, automatizamos a validação do código e a distribuição do artefato, reduzindo etapas manuais e aumentando a confiabilidade do processo."

## 5. Inteligência artificial aplicada ao DevOps

Foi utilizado o Kiro para realizar uma revisão técnica da infraestrutura Terraform da Aula 05.

A ferramenta recebeu os arquivos do projeto e um prompt solicitando uma análise de segurança, boas práticas e possíveis problemas de configuração.

### Resultados

O Kiro identificou 14 pontos de melhoria, organizados por prioridade.

Entre os principais pontos identificados:

- Senha do banco armazenada em texto no arquivo local de variáveis.
- Acesso SSH liberado para `0.0.0.0/0`.
- AMI da EC2 fixada por identificador.
- RDS sem proteção contra exclusão.
- Ausência de algumas configurações de monitoramento.

A ferramenta também identificou pontos positivos, como a definição do RDS em sub-redes privadas e a restrição de acesso ao banco pelo Security Group da EC2.

### Benefícios

- Identificação preventiva de riscos.
- Apoio à revisão de infraestrutura como código.
- Sugestões de melhorias de segurança.
- Maior compreensão das configurações da AWS.

**Limitação:** a utilização apresentada corresponde a uma análise assistida por IA com Kiro. Não representa um agente Bedrock integrado automaticamente à pipeline.

## 6. Aprendizados e evolução

Durante o desenvolvimento foram trabalhados:

- Versionamento com Git e GitHub.
- Construção e execução de imagens Docker.
- Organização de aplicações e serviços.
- Infraestrutura como código com Terraform.
- Configuração de redes e permissões na AWS.
- Configuração de EC2 e RDS por meio de Terraform.
- Gerenciamento de estado remoto.
- Testes automatizados.
- Integração contínua com GitHub Actions.
- Publicação de imagens no Amazon ECR.
- Utilização de inteligência artificial para revisão técnica.

### Maior desafio

Um dos maiores desafios foi integrar as ferramentas e os serviços envolvidos, especialmente a configuração das credenciais temporárias da AWS, o acesso ao Amazon ECR e a automação da publicação das imagens.

Durante essa etapa, foi necessário identificar e corrigir problemas de configuração das variáveis do pipeline e do acesso ao registro de imagens.

### O que faria diferente?

Organizaria desde o início uma estrutura mais modular, com ambientes separados, variáveis bem definidas e validações de segurança automatizadas.

Também planejaria antecipadamente a implantação contínua na EC2, estratégias de rollback e monitoramento da aplicação.

## 7. Próximos passos

- Automatizar a atualização da aplicação na EC2.
- Implementar estratégias Blue/Green ou Canary.
- Criar mecanismo de rollback.
- Integrar análise de segurança ao pipeline.
- Evoluir a utilização de IA para uma integração automatizada.
- Ampliar o monitoramento e a observabilidade.
- Validar e restabelecer o backend remoto do Terraform na conta AWS utilizada.

## 8. Roteiro da demonstração

| Etapa | Demonstração |
|---|---|
| 1 | Apresentar o repositório principal |
| 2 | Mostrar os arquivos de infraestrutura Terraform |
| 3 | Mostrar Dockerfile e testes da API |
| 4 | Apresentar execução verde no GitHub Actions |
| 5 | Mostrar as imagens publicadas no Amazon ECR |
| 6 | Apresentar a revisão técnica realizada com Kiro |
| 7 | Explicar os aprendizados e próximos passos |

**Plano de contingência:** caso a sessão AWS Learner Lab expire, utilizar capturas de tela e evidências previamente salvas do GitHub Actions e Amazon ECR.

## 9. Encerramento

O projeto TechNova permitiu aplicar conceitos fundamentais de DevOps, conectando desenvolvimento de software, infraestrutura como código, conteinerização, automação e inteligência artificial.

Uma das principais evoluções foi transformar uma aplicação executada localmente em um fluxo automatizado de testes, construção de imagens Docker e publicação na AWS.

A implementação demonstrou a importância do versionamento, da automação, da segurança e da melhoria contínua no ciclo de desenvolvimento de software.

O projeto também permitiu identificar limitações técnicas e oportunidades de evolução, especialmente na implantação contínua, no gerenciamento da infraestrutura e na observabilidade.

**Resultado:** pipeline de testes, construção e publicação de imagens Docker no Amazon ECR implementado e validado com sucesso.
