# Hello, Cloud!

Projeto de estudo de **integração contínua e entrega/deploy contínuo (CI/CD)**, usando uma aplicação simples em Vue 3 + Vite como base para praticar a automação do caminho entre código e deploy.

Repositório: [yagogoltara/hello-cloud](https://github.com/yagogoltara/hello-cloud).

## Objetivo

O foco é construir e evoluir pipelines de CI/CD: instalar dependências, validar alterações, gerar artefatos e automatizar a entrega da aplicação. Docker entra como ferramenta de apoio para empacotar e executar a aplicação ao longo desse fluxo.

A interface inclui um terminal demonstrativo interativo e um fluxo ilustrativo de code, build e deploy. Esses elementos são visuais e não executam uma pipeline real.

## Estado atual

- Aplicação Vue 3 + Vite com execução local e build de produção.
- Geração de arquivos estáticos em `dist/`.
- Configuração de pipeline e Dockerfile ainda não adicionados.

## Fluxo de CI/CD a desenvolver

1. Obter o código do repositório.
2. Instalar as dependências com `npm ci`.
3. Executar as validações que forem adicionadas ao projeto.
4. Gerar o build com `npm run build`.
5. Publicar o artefato ou a imagem de container.
6. Fazer o deploy e verificar a aplicação no ambiente de destino.

Esse fluxo representa o objetivo dos estudos; as etapas automatizadas serão implementadas conforme a evolução do projeto.

## Executar localmente

Use Node.js 22.12+ ou 24 LTS e npm.

```sh
git clone https://github.com/yagogoltara/hello-cloud.git
cd hello-cloud
```

Instale as dependências e inicie o servidor de desenvolvimento:

```sh
npm ci
npm run dev
```

## Build de produção

```sh
npm run build
```

Os arquivos estáticos são gerados em `dist/`. Essa pasta é o artefato de build que poderá ser publicado pela pipeline ou incluído em uma imagem de container. A aplicação não exige backend, serviços externos ou variáveis de ambiente.

Para conferir o build localmente:

```sh
npm run preview
```

O servidor de preview é apenas para validação local.
