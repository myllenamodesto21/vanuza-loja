begin;
update public.produtos set marca = 'Eudora' where nome ~* '(\mcub 6\M|intention for man|kit chique e envolvente)';
update public.produtos set marca = 'O Boticário' where nome ~* '(sophie toy story|^dream body splash|^balm p[oó]s-barba men)';
update public.produtos set marca = 'Quem disse, Berenice?' where nome ~* 'skin\.q';
commit;
select nome, marca from public.produtos where nome ~* '(cub 6|intention|chique e envolvente|sophie toy|dream body|balm p|skin\.q|ultra bond)' order by nome;
