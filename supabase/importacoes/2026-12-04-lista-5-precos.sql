-- Preços repetidos com até R$ 1 de diferença entre as listas: vale o maior (pedido de 04/12/2026).
begin;
update public.produtos set preco = 65.90 where nome = 'Eudora Glam Duo Clinical Batom Líquido Micropigmentação 3,5 g';
update public.produtos set preco = 70.00 where nome = 'Pó Facial Solto Translúcido Instamatte 10 g';
commit;
select nome, preco from public.produtos where nome in ('Eudora Glam Duo Clinical Batom Líquido Micropigmentação 3,5 g','Pó Facial Solto Translúcido Instamatte 10 g','Supermate Batom Líquido Vermelho Beijo que Fica 4 ml','Eudora Make Forever Máscara para Sobrancelhas Incolor à Prova d''Água 4 g');
