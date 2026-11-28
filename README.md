# PromoRadar
Comparador de ofertas brasileiro. Interface responsiva sem dependências, API Vercel e PostgreSQL Supabase.

## Implantação
Execute supabase/schema.sql em um projeto dedicado. Configure SUPABASE_URL e SUPABASE_PUBLISHABLE_KEY na Vercel (somente publishable ou anon, nunca service_role). Faça novo deploy. Cadastre ofertas e observações verificadas no SQL Editor. Sem banco, o site mostra referências históricas separadas, não ofertas atuais. Favoritos e meta ficam no navegador. Coleta automática, login e notificações ainda não estão implementados.