begin;
insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, variacoes, visivel)
select v.nome, v.descricao, v.preco, v.marca, v.publico, (select id from public.categorias where slug = 'kits-e-presentes'),
       v.extras, array_remove(array[(select id from public.temas where slug = v.tema)]::uuid[], null), '[]'::jsonb, false
from (values
 ($t$Kit Presente Natal Instance Morango Irresistível (2 itens)$t$, $t$Kit presente de Natal com 2 itens da linha Instance Morango Irresistível, da Eudora, com a fragrância doce e frutada do morango. Chega pronto para presentear.$t$, 75.00, 'Eudora', array['ela'], '{}'::uuid[], 'natal'),
 ($t$Kit Presente Natal Magnific Rouge Camélia: Loção Hidratante + Perfume$t$, $t$Kit presente de Natal Magnific Rouge Camélia, da Eudora, com perfume e loção hidratante da mesma fragrância, para perfumar e hidratar a pele.

O kit tem:
• Perfume Magnific Rouge Camélia
• Loção hidratante 200 ml$t$, 175.00, 'Eudora', array['ela'], '{}'::uuid[], 'natal'),
 ($t$Kit Presente Natal Diva Esplêndida (3 itens)$t$, $t$Kit presente de Natal com 3 itens da linha Diva Esplêndida, da Eudora, com a fragrância feminina e marcante da linha Diva. Chega pronto para presentear.$t$, 150.00, 'Eudora', array['ela'], '{}'::uuid[], 'natal'),
 ($t$Kit Presente Infantil Sophie Spider-Gwen: Colônia + Loção Acetinada$t$, $t$Kit presente infantil Sophie Spider-Gwen, de O Boticário, inspirado na heroína Spider-Gwen. A fragrância é frutal, com notas de pera e baunilha, e a loção deixa a pele hidratada e com brilho.

O kit tem:
• Colônia infantil 100 ml
• Loção corporal acetinada 120 ml$t$, 170.00, 'O Boticário', array['infantil'], array_remove(array[(select id from public.categorias where slug = 'infantil')]::uuid[], null), null)
) as v(nome, descricao, preco, marca, publico, extras, tema)
where not exists (select 1 from public.produtos p where lower(p.nome) = lower(v.nome));

update public.produtos set nome = 'Kit Presente Natal Niina Secrets Make: Iluminador + Delineador + Pincel',
  descricao = $t$Kit presente de Natal de maquiagem da linha Niina Secrets, da Eudora, em caixa presenteável.

O kit tem:
• Iluminador Soft Petals Rosé Perolado 3 g
• Delineador líquido Crystal Rose Gold 3 g
• Mini pincel multifuncional com cerdas duo fiber
• Caixa presenteável$t$
where nome = 'Kit Presente Natal Niina Secrets Make (3 itens)';
commit;
select nome, preco, (select string_agg(t.nome, ',') from public.temas t where t.id = any(temas)) as tema,
  (select nome from public.categorias c where c.id = categoria_id) as cat, char_length(nome) as tam
from public.produtos where nome ~ '(Instance Morango|Magnific Rouge|Diva Esplêndida|Sophie Spider-Gwen|Niina Secrets Make)' order by nome;
