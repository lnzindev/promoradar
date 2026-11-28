# PromoRadar

Comparador brasileiro de preços e promoções. Interface HTML/CSS/JS, API Node.js na Vercel e Supabase PostgreSQL.

## Configuração
Crie um projeto Supabase exclusivo, execute `supabase/schema.sql` e configure `SUPABASE_URL` e `SUPABASE_PUBLISHABLE_KEY` na Vercel. Use somente chave publishable/anon; nunca publique chaves secretas. Cadastre ofertas verificadas no banco e registre observações em `price_history`. A API é somente leitura. Favoritos e meta são locais por navegador. A coleta automática, autenticação e notificações ainda não estão implementadas. Sem conexão, a interface exibe somente referências históricas identificadas, nunca ofertas atuais inventadas.
