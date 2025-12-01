# Mini CRUD com Terraform 🚀

Um mini projeto de CRUD desenvolvido com **TypeScript**, **Express** e **PostgreSQL** para praticar a infraestrutura como código com **Terraform**.

## Objetivo

Este projeto é um mini CRUD de tarefas criado com o propósito principal de **aprender e praticar Terraform**. Demonstra como definir e provisionar infraestrutura utilizando Docker via Terraform.

## Tecnologias

- **Backend**: Express.js (TypeScript)
- **Banco de Dados**: PostgreSQL 15
- **Containerização**: Docker
- **Infraestrutura como Código**: Terraform
- **Runtime**: Node.js 20

## Estrutura do Projeto

```
backend-terraform/
├── infra/
│   ├── main.tf          # Configuração Terraform
│   ├── terraform.tfstate
│   └── terraform.tfstate.backup
├── src/
│   ├── db.ts            # Conexão com PostgreSQL
│   ├── routes.ts        # Rotas da API
│   └── server.ts        # Configuração do servidor Express
├── Dockerfile           # Imagem Docker da aplicação
├── package.json         # Dependências Node
├── tsconfig.json        # Configuração TypeScript
└── README.md
```

## API - Endpoints

### GET `/api/tasks`
Retorna todas as tarefas cadastradas.

**Resposta:**
```json
[
  { "id": 1, "title": "Tarefa 1" },
  { "id": 2, "title": "Tarefa 2" }
]
```

### POST `/api/tasks`
Cria uma nova tarefa.

**Body:**
```json
{ "title": "Nova tarefa" }
```

**Resposta:**
```json
{ "id": 3, "title": "Nova tarefa" }
```

### DELETE `/api/tasks/:id`
Deleta uma tarefa pelo ID.

**Resposta:**
```json
{ "message": "Removido" }
```

## Configuração com Terraform

O arquivo `infra/main.tf` define:

- **Docker Network**: Rede virtual para comunicação entre containers
- **PostgreSQL Container**: Banco de dados com configurações iniciais
- **Express App Image**: Build da imagem Docker da aplicação
- **Express App Container**: Container rodando a aplicação na porta 3000

### Variáveis de Ambiente (Docker)

```
DB_HOST=localhost
DB_USER=postgres
DB_PASS=123455
DB_NAME=tasksdb
```

## Como Usar

### Pré-requisitos

- Docker & Docker Compose
- Terraform
- Node.js 20+

### Instalação e Execução

1. **Clone ou extraia o projeto**

2. **Instale as dependências do Node**
```bash
npm install
```

3. **Inicialize o Terraform** (na pasta `infra/`)
```bash
cd infra
terraform init
```

4. **Aplique a infraestrutura**
```bash
terraform plan
terraform apply
```

5. **Crie a tabela no banco de dados**

Conecte ao PostgreSQL:
```bash
docker exec -it postgres-db psql -U postgres -d tasksdb
```

Execute o SQL:
```sql
CREATE TABLE tasks (
  id SERIAL PRIMARY KEY,
  title VARCHAR(255) NOT NULL
);
```

6. **Teste a API**

```bash
# Listar tarefas
curl http://localhost:3000/api/tasks

# Criar tarefa
curl -X POST http://localhost:3000/api/tasks \
  -H "Content-Type: application/json" \
  -d '{"title":"Minha tarefa"}'

# Deletar tarefa
curl -X DELETE http://localhost:3000/api/tasks/1
```

### Desenvolvimento Local

Para desenvolvimento sem Terraform:

```bash
npm run dev
```

### Build e Deploy

```bash
# Build da aplicação
npm run build

# Iniciar a aplicação
npm start
```

## Destruição da Infraestrutura

Para remover todos os recursos criados pelo Terraform:

```bash
cd infra
terraform destroy
```

## Aprendizados Terraform

Este projeto demonstra:

- ✅ Providers Docker
- ✅ Recursos: Networks, Images, Containers
- ✅ Variáveis de ambiente em containers
- ✅ Dependências entre recursos (`depends_on`)
- ✅ State management (terraform.tfstate)
- ✅ Configuração de portas e redes