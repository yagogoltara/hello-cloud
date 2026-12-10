# Hello, Cloud!

Página simples em Vue 3 + Vite para servir de base aos estudos de Docker e pipelines de CI/CD. Inclui um terminal demonstrativo interativo e um fluxo ilustrativo de code, build e deploy.

## Executar localmente

Use Node.js 22.12+ ou 24 LTS e npm. Na pasta `hello-cloud-world`:

```sh
npm ci
npm run dev
```

## Build de produção

```sh
npm run build
```

Os arquivos estáticos são gerados em `dist/`. Essa é a pasta a ser servida pelo futuro container. A aplicação não exige backend, serviços externos ou variáveis de ambiente.

Para conferir o build localmente:

```sh
npm run preview
```

O servidor de preview é apenas para validação local. O Dockerfile e a configuração de pipeline podem ser adicionados posteriormente.
