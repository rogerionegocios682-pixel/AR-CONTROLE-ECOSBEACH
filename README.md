# Controle de Ar-Condicionado

Sistema mobile-first para 28 equipamentos: escritório, recepção, 2 no salão do restaurante e 24 apartamentos.

## Abas
1. Dashboard: manutenção nos últimos 30 dias, faltantes, quebrados e últimos 3 técnicos.
2. Manutenção: técnico + CPF validado, setor/apartamento, foto da câmera, tipo de serviço, descrição, registro e PDF.
3. Cadastro: nome, referência, BTUs, marca, modelo, data de compra e status.
4. Histórico: busca e filtros por serviço/período; o que, quando e quem fez.
5. Configurações: logo, empresa, CNPJ validado, endereço, telefone, e-mail e responsável.

Projeto Supabase configurado: `ar-ecosbeach` (`https://bpsuqauojfedyrjogmwv.supabase.co`), com SQL executado, chave publishable em `config.js` e leitura REST conferida com 28 equipamentos (AR-01 a AR-28). Essa chave é pública por desenho e pode ir no frontend; nunca use `service_role`/secret key no navegador.

## Preview local
```bash
python3 -m http.server 4173
```
Abra http://localhost:4173

## Testes
```bash
node tests/logic.test.js
```

## Segurança
O SQL inclui políticas abertas de MVP sem login para validação interna. Antes de publicar para uso externo, ativar Supabase Auth e restringir RLS por usuário/empresa. Fotos são comprimidas no aparelho; para volume maior, migrar `photo_url`/`logo_url` para Supabase Storage.
