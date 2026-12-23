# Saldo Diário — Controle Financeiro

Aplicação web React/Vite para controle financeiro pessoal baseada em saldo acumulado dia a dia, entradas/saídas previstas e realizadas, visão mensal, planejamento, metas e alertas de saldo negativo.

## Rodar localmente

```bash
npm install
npm run dev
```

## Build

```bash
npm run build
```

## Persistência atual

O aplicativo persiste dados no localStorage do navegador. Para autenticação e sincronização via Supabase, o arquivo `supabase/schema.sql` oferece a estrutura inicial com RLS. A integração cliente/auth precisa ser configurada com as credenciais de projeto (não incluídas no repositório).

## Fórmula de projeção

Saldo final diário = saldo inicial + entradas (realizadas e previstas) − saídas (realizadas e previstas). A projeção mensal inclui lançamentos futuros; o agregado de entradas/saídas diferencia status para indicadores.
