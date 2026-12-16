-- Rode no Supabase: SQL Editor > New query > Run

-- 1) Colunas usadas pelo painel (se já existirem, nada acontece)
alter table public.imoveis
  add column if not exists endereco text,
  add column if not exists numero text,
  add column if not exists salas integer default 1,
  add column if not exists cozinhas integer default 1;

-- 2) Só o corretor logado pode criar, editar ou excluir imóveis
drop policy if exists "Escrita publica de imoveis" on public.imoveis;
drop policy if exists "Atualizacao publica de imoveis" on public.imoveis;
drop policy if exists "Exclusao publica de imoveis" on public.imoveis;
drop policy if exists "Corretor insere" on public.imoveis;
drop policy if exists "Corretor atualiza" on public.imoveis;
drop policy if exists "Corretor exclui" on public.imoveis;
create policy "Corretor insere" on public.imoveis for insert to authenticated with check (true);
create policy "Corretor atualiza" on public.imoveis for update to authenticated using (true) with check (true);
create policy "Corretor exclui" on public.imoveis for delete to authenticated using (true);

-- 3) Só o corretor logado envia ou remove fotos (a leitura continua pública)
drop policy if exists "Corretor envia fotos" on storage.objects;
drop policy if exists "Corretor atualiza fotos" on storage.objects;
drop policy if exists "Corretor remove fotos" on storage.objects;
create policy "Corretor envia fotos" on storage.objects for insert to authenticated with check (bucket_id = 'fotos-imoveis');
create policy "Corretor atualiza fotos" on storage.objects for update to authenticated using (bucket_id = 'fotos-imoveis');
create policy "Corretor remove fotos" on storage.objects for delete to authenticated using (bucket_id = 'fotos-imoveis');
