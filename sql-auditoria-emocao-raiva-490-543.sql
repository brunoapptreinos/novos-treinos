-- Auditoria Emoção (Controle da Raiva) 490-543: ATUALIZA existentes, sem cadastro novo.
-- Localiza por ordem + tipo_treino='Emoção' (trava: exatamente 1 por ordem),
-- renomeia para o título original, mantém slug/link #slug/conjunto, avisar no último.
-- NÃO mexe em conjuntos_treino (cópia por paciente): conferir vinculados antes de rodar,
-- porque a quantidade/posição do avisar muda na maioria dos treinos.
begin;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=490 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 490: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=490 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Nomear a emoção e dizer o porque delas. (Completo)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>8;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Nomear a emoção e dizer o porque delas. (Completo) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-nomear-emocoes-completo/1',true),(2,'2. Nomear a emoção e dizer o porque delas. (Completo) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-nomear-emocoes-completo/2',false),(3,'3. Nomear a emoção e dizer o porque delas. (Completo) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-nomear-emocoes-completo/3',false),(4,'4. Nomear a emoção e dizer o porque delas. (Completo) (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#emocao-nomear-emocoes-completo/4',false),(5,'5. Nomear a emoção e dizer o porque delas. (Completo) (pergunta 13, pergunta 14, pergunta 15)','https://brunoapptreinos.github.io/novos-treinos/#emocao-nomear-emocoes-completo/5',false),(6,'6. Nomear a emoção e dizer o porque delas. (Completo) (pergunta 16, pergunta 17, pergunta 18)','https://brunoapptreinos.github.io/novos-treinos/#emocao-nomear-emocoes-completo/6',false),(7,'7. Nomear a emoção e dizer o porque delas. (Completo) (pergunta 19, pergunta 20, pergunta 21)','https://brunoapptreinos.github.io/novos-treinos/#emocao-nomear-emocoes-completo/7',false),(8,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=491 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 491: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=491 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='1. Nomear emoção e dizer o porque',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 1. Nomear emoção e dizer o porque (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-reconhecer-a-raiva-no-rosto/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=492 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 492: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=492 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='2. Nomear emoção e dizer o porque',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 2. Nomear emoção e dizer o porque (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-reconhecer-a-raiva-no-corpo/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=493 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 493: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=493 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='3. Nomear emoção e dizer o porque',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 3. Nomear emoção e dizer o porque (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-o-que-me-deixa-com-raiva/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=494 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 494: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=494 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='4. Nomear emoção e dizer o porque',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 4. Nomear emoção e dizer o porque (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-raiva-pequena-media-e-grande/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=495 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 495: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=495 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='5. Nomear emoção e dizer o porque',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 5. Nomear emoção e dizer o porque (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-termometro-da-raiva/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=496 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 496: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=496 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='6. Nomear emoção e dizer o porque',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 6. Nomear emoção e dizer o porque (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-parar-e-respirar/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=497 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 497: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=497 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='7. Nomear emoção e dizer o porque',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 7. Nomear emoção e dizer o porque (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-contar-ate-dez/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=498 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 498: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=498 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Emoções! 1. (Feliz, brava, chorando)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Emoções! 1. (Feliz, brava, chorando) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-pedir-uma-pausa/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=499 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 499: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=499 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Emoções! 2. (Amorosos, muito triste, sorrindo)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Emoções! 2. (Amorosos, muito triste, sorrindo) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-ir-para-o-cantinho-da-calma/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=500 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 500: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=500 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Emoções! 3. (Muito feliz, pouco tímida, sorriso meigo)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Emoções! 3. (Muito feliz, pouco tímida, sorriso meigo) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-apertar-a-almofada/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=501 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 501: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=501 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Emoções! 4. (Feliz, super feliz, feliz)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Emoções! 4. (Feliz, super feliz, feliz) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-beber-agua-para-se-acalmar/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=502 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 502: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=502 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Como o Cebolinha está? 1.',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Como o Cebolinha está? 1. (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-desenhar-o-que-sinto/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=503 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 503: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=503 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Como o Cebolinha está? 2.',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Como o Cebolinha está? 2. (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-ouvir-musica-para-se-acalmar/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=504 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 504: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=504 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Como o Cebolinha está? 3.',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Como o Cebolinha está? 3. (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-correr-e-gastar-energia/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=505 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 505: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=505 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Como o Cebolinha está? 4.',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Como o Cebolinha está? 4. (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-falar-em-vez-de-gritar/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=506 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 506: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=506 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Como o Cebolinha está?',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Como o Cebolinha está? (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-usar-palavras-para-a-raiva/1',true),(2,'2. Como o Cebolinha está? (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-usar-palavras-para-a-raiva/2',false),(3,'3. Como o Cebolinha está? (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-usar-palavras-para-a-raiva/3',false),(4,'4. Como o Cebolinha está? (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#emocao-usar-palavras-para-a-raiva/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=507 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 507: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=507 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Que emoção é essa? E porque está assim? Dê duas resposta! 1.',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Que emoção é essa? E porque está assim? Dê duas resposta! 1. (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-pedir-ajuda-quando-estou-bravo/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=508 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 508: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=508 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Que emoção é essa? E porque está assim? Dê duas resposta! 2.',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Que emoção é essa? E porque está assim? Dê duas resposta! 2. (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-esperar-a-minha-vez/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=509 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 509: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=509 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='1. (auto percepção) (3 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 1. (auto percepção) (3 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-aceitar-o-nao/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=510 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 510: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=510 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='2. (3 estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 2. (3 estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-aceitar-perder-no-jogo/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=511 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 511: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=511 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='3. (auto percepção) (4 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 3. (auto percepção) (4 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-o-brinquedo-quebra/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=512 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 512: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=512 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='1. (autopercepção)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 1. (autopercepção) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-alguem-pega-meu-brinquedo/1',true),(2,'2. 1. (autopercepção) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-alguem-pega-meu-brinquedo/2',false),(3,'3. 1. (autopercepção) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-alguem-pega-meu-brinquedo/3',false),(4,'4. 1. (autopercepção) (pergunta 10)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-alguem-pega-meu-brinquedo/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=513 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 513: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=513 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Entendendo o motivo da emoção (Causa)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>4;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Entendendo o motivo da emoção (Causa) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-nao-consigo-fazer/1',true),(2,'2. Entendendo o motivo da emoção (Causa) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-nao-consigo-fazer/2',false),(3,'3. Entendendo o motivo da emoção (Causa) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-nao-consigo-fazer/3',false),(4,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=514 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 514: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=514 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='4. (Causa)(3 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 4. (Causa)(3 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-certo-ou-errado-quando-estou-bravo/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=515 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 515: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=515 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='5. (Causa)(3 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 5. (Causa)(3 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-expressar-a-raiva-de-forma-apropriada/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=516 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 516: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=516 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='6. (Causa)(3 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 6. (Causa)(3 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-nao-bater-nao-empurrar/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=517 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 517: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=517 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='1. Expressando a Raiva',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 1. Expressando a Raiva (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-nao-gritar-com-os-colegas/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=518 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 518: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=518 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='2. Expressando a Raiva',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 2. Expressando a Raiva (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-pedir-desculpas-depois-da-raiva/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=519 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 519: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=519 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='3. Expressando a Raiva',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 3. Expressando a Raiva (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-consertar-o-que-fiz/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=520 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 520: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=520 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='4. Expressando a Raiva',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 4. Expressando a Raiva (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-como-o-outro-se-sente/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=521 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 521: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=521 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Expressando a Raiva de Forma Apropriada (3 ESTÍMULOS)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Expressando a Raiva de Forma Apropriada (3 ESTÍMULOS) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-raiva-do-colega-o-que-fazer/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=522 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 522: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=522 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='1. Expressão e regulação das emoções',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 1. Expressão e regulação das emoções (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-se-afastar-para-se-acalmar/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=523 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 523: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=523 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='2. (Completo) Expressão e regulação das emoções',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 2. (Completo) Expressão e regulação das emoções (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-respiracao-da-flor-e-da-vela/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=524 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 524: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=524 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='3. Expressão e regulação das emoções',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 3. Expressão e regulação das emoções (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-pensar-antes-de-agir/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=525 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 525: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=525 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='4. Expressão e regulação das emoções',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 4. Expressão e regulação das emoções (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-escolher-uma-boa-solucao/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=526 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 526: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=526 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='5. Expressão e regulação das emoções',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. 5. Expressão e regulação das emoções (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-problema-pequeno-ou-grande/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=527 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 527: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=527 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='(Completo) Expressão e regulação das emoções',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>6;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. (Completo) Expressão e regulação das emoções (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-sinais-de-que-a-raiva-vem/1',true),(2,'2. (Completo) Expressão e regulação das emoções (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-sinais-de-que-a-raiva-vem/2',false),(3,'3. (Completo) Expressão e regulação das emoções (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-sinais-de-que-a-raiva-vem/3',false),(4,'4. (Completo) Expressão e regulação das emoções (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#emocao-sinais-de-que-a-raiva-vem/4',false),(5,'5. (Completo) Expressão e regulação das emoções (pergunta 13, pergunta 14, pergunta 15)','https://brunoapptreinos.github.io/novos-treinos/#emocao-sinais-de-que-a-raiva-vem/5',false),(6,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=528 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 528: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=528 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Copy of Que emoção é essa? E porque está assim? Dê duas resposta!',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>4;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Copy of Que emoção é essa? E porque está assim? Dê duas resposta! (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-maos-fechadas-corpo-tenso/1',true),(2,'2. Copy of Que emoção é essa? E porque está assim? Dê duas resposta! (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-maos-fechadas-corpo-tenso/2',false),(3,'3. Copy of Que emoção é essa? E porque está assim? Dê duas resposta! (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-maos-fechadas-corpo-tenso/3',false),(4,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=529 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 529: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=529 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Expressando a Raiva de Forma Apropriada',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Expressando a Raiva de Forma Apropriada (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-falar-com-a-professora/1',true),(2,'2. Expressando a Raiva de Forma Apropriada (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-falar-com-a-professora/2',false),(3,'3. Expressando a Raiva de Forma Apropriada (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-falar-com-a-professora/3',false),(4,'4. Expressando a Raiva de Forma Apropriada (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#emocao-falar-com-a-professora/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=530 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 530: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=530 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Entendendo o motivo da emoção (Causa) (3 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Entendendo o motivo da emoção (Causa) (3 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-falar-com-a-familia/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=531 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 531: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=531 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Sentimentos e expressões faciais',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Sentimentos e expressões faciais (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-esperar-na-fila-sem-brigar/1',true),(2,'2. Sentimentos e expressões faciais (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-esperar-na-fila-sem-brigar/2',false),(3,'3. Sentimentos e expressões faciais (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-esperar-na-fila-sem-brigar/3',false),(4,'4. Sentimentos e expressões faciais (pergunta 10)','https://brunoapptreinos.github.io/novos-treinos/#emocao-esperar-na-fila-sem-brigar/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=532 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 532: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=532 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Emoções!033',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Emoções!033 (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-dividir-brinquedos-sem-brigar/1',true),(2,'2. Emoções!033 (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-dividir-brinquedos-sem-brigar/2',false),(3,'3. Emoções!033 (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-dividir-brinquedos-sem-brigar/3',false),(4,'4. Emoções!033 (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#emocao-dividir-brinquedos-sem-brigar/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=533 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 533: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=533 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Como você se sente (sentimentos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Como você se sente (sentimentos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-brincar-junto-sem-brigar/1',true),(2,'2. Como você se sente (sentimentos) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-brincar-junto-sem-brigar/2',false),(3,'3. Como você se sente (sentimentos) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-brincar-junto-sem-brigar/3',false),(4,'4. Como você se sente (sentimentos) (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#emocao-brincar-junto-sem-brigar/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=534 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 534: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=534 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Entendendo o motivo da emoção (Causa) (3 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>4;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Entendendo o motivo da emoção (Causa) (3 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-riem-de-mim/1',true),(2,'2. Entendendo o motivo da emoção (Causa) (3 Estímulos) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-riem-de-mim/2',false),(3,'3. Entendendo o motivo da emoção (Causa) (3 Estímulos) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-riem-de-mim/3',false),(4,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=535 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 535: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=535 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Regulação emocional',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Regulação emocional (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-me-chamam-de-apelido/1',true),(2,'2. Regulação emocional (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-me-chamam-de-apelido/2',false),(3,'3. Regulação emocional (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-me-chamam-de-apelido/3',false),(4,'4. Regulação emocional (pergunta 10)','https://brunoapptreinos.github.io/novos-treinos/#emocao-quando-me-chamam-de-apelido/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=536 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 536: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=536 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='COMO VOCÊ SE SENTE?',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. COMO VOCÊ SE SENTE? (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-ignorar-provocacoes/1',true),(2,'2. COMO VOCÊ SE SENTE? (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-ignorar-provocacoes/2',false),(3,'3. COMO VOCÊ SE SENTE? (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-ignorar-provocacoes/3',false),(4,'4. COMO VOCÊ SE SENTE? (pergunta 10)','https://brunoapptreinos.github.io/novos-treinos/#emocao-ignorar-provocacoes/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=537 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 537: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=537 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='cartas da raiva (5 ESTÍMULOS)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. cartas da raiva (5 ESTÍMULOS) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-sair-de-perto-da-provocacao/1',true),(2,'2. cartas da raiva (5 ESTÍMULOS) (pergunta 4, pergunta 5)','https://brunoapptreinos.github.io/novos-treinos/#emocao-sair-de-perto-da-provocacao/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=538 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 538: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=538 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Compaixão e Ceder em Situações Sociais',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>4;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Compaixão e Ceder em Situações Sociais (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-calma-na-sala-de-aula/1',true),(2,'2. Compaixão e Ceder em Situações Sociais (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-calma-na-sala-de-aula/2',false),(3,'3. Compaixão e Ceder em Situações Sociais (pergunta 7, pergunta 8)','https://brunoapptreinos.github.io/novos-treinos/#emocao-calma-na-sala-de-aula/3',false),(4,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=539 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 539: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=539 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Identificação de Sentimentos e Incômodos',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Identificação de Sentimentos e Incômodos (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-calma-no-recreio/1',true),(2,'2. Identificação de Sentimentos e Incômodos (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-calma-no-recreio/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=540 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 540: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=540 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='IDENTIFICAR EMOÇÕES',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. IDENTIFICAR EMOÇÕES (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-calma-em-casa/1',true),(2,'2. IDENTIFICAR EMOÇÕES (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-calma-em-casa/2',false),(3,'3. IDENTIFICAR EMOÇÕES (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-calma-em-casa/3',false),(4,'4. IDENTIFICAR EMOÇÕES (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#emocao-calma-em-casa/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=541 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 541: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=541 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Que emoção é essa? E porque está assim? Dê duas resposta!',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>4;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Que emoção é essa? E porque está assim? Dê duas resposta! (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-depois-da-raiva-voltar-a-brincar/1',true),(2,'2. Que emoção é essa? E porque está assim? Dê duas resposta! (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-depois-da-raiva-voltar-a-brincar/2',false),(3,'3. Que emoção é essa? E porque está assim? Dê duas resposta! (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-depois-da-raiva-voltar-a-brincar/3',false),(4,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=542 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 542: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=542 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='cartas da raiva',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>6;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. cartas da raiva (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-meu-plano-para-me-acalmar/1',true),(2,'2. cartas da raiva (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-meu-plano-para-me-acalmar/2',false),(3,'3. cartas da raiva (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-meu-plano-para-me-acalmar/3',false),(4,'4. cartas da raiva (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#emocao-meu-plano-para-me-acalmar/4',false),(5,'5. cartas da raiva (pergunta 13, pergunta 14, pergunta 15)','https://brunoapptreinos.github.io/novos-treinos/#emocao-meu-plano-para-me-acalmar/5',false),(6,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; v_n int; begin
select count(*) into v_n from public.biblioteca_treinos where ordem=543 and tipo_treino='Emoção';
if v_n<>1 then raise exception 'Emoção ordem 543: % treinos por ordem+tipo (esperado 1)', v_n; end if;
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=543 and tipo_treino='Emoção';
update public.biblioteca_treinos set nome='Como você acha que ele está se sentindo?',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Emoção' from (values (1,'1. Como você acha que ele está se sentindo? (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#emocao-revisando-controle-da-raiva/1',true),(2,'2. Como você acha que ele está se sentindo? (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#emocao-revisando-controle-da-raiva/2',false),(3,'3. Como você acha que ele está se sentindo? (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#emocao-revisando-controle-da-raiva/3',false),(4,'4. Como você acha que ele está se sentindo? (pergunta 10)','https://brunoapptreinos.github.io/novos-treinos/#emocao-revisando-controle-da-raiva/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
commit;
select nome,tipo_treino,ordem,conjuntos_count from public.biblioteca_treinos where ordem between 490 and 543 and tipo_treino='Emoção' order by ordem;
