-- A foto antiga do Novo Liz (era do Liz Aura) ficou sem uso depois da parte 2.
update public.produtos set fotos = array_remove(fotos, '/fotos-catalogo/liz-novo.webp')
where nome = 'Liz Desodorante Colônia 100 ml';
