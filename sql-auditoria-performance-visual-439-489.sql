-- Auditoria Performance Visual 439-489: ATUALIZA treinos existentes (sem cadastro novo).
-- Localiza pelo nome antigo exato + ordem, renomeia para o titulo original do Wordwall,
-- ajusta conjuntos ao original (slug/link #slug/conjunto mantidos), avisar no ultimo.
-- NAO mexe em conjuntos_treino (copia por paciente): conferir vinculados antes de rodar.
begin;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=439 and tipo_treino='Performance Visual' and lower(nome) in (lower('B — Seguir sequência visual - Parte 2'),lower('B — Seguir sequência visual - Parte 2')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 439 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='B — Seguir sequência visual - Parte 2',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>7;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. B — Seguir sequência visual - Parte 2 (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-objetos-identicos/1',true),(2,'2. B — Seguir sequência visual - Parte 2 (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-objetos-identicos/2',false),(3,'3. B — Seguir sequência visual - Parte 2 (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-objetos-identicos/3',false),(4,'4. B — Seguir sequência visual - Parte 2 (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-objetos-identicos/4',false),(5,'5. B — Seguir sequência visual - Parte 2 (pergunta 13, pergunta 14, pergunta 15)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-objetos-identicos/5',false),(6,'6. B — Seguir sequência visual - Parte 2 (pergunta 16, pergunta 17)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-objetos-identicos/6',false),(7,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=440 and tipo_treino='Performance Visual' and lower(nome) in (lower('A — Contagem visual - Parte 1'),lower('A — Contagem visual - Parte 1')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 440 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='A — Contagem visual - Parte 1',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>4;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. A — Contagem visual - Parte 1 (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-animais-identicos/1',true),(2,'2. A — Contagem visual - Parte 1 (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-animais-identicos/2',false),(3,'3. A — Contagem visual - Parte 1 (pergunta 7, pergunta 8)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-animais-identicos/3',false),(4,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=441 and tipo_treino='Performance Visual' and lower(nome) in (lower('O que combina?'),lower('O que combina?')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 441 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='O que combina?',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>4;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. O que combina? (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-alimentos-identicos/1',true),(2,'2. O que combina? (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-alimentos-identicos/2',false),(3,'3. O que combina? (pergunta 7, pergunta 8)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-alimentos-identicos/3',false),(4,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=442 and tipo_treino='Performance Visual' and lower(nome) in (lower('2. Agrupar itens por cômodo (Escritório, quarto)'),lower('2. Agrupar itens por cômodo (Escritório, quarto)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 442 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='2. Agrupar itens por cômodo (Escritório, quarto)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 2. Agrupar itens por cômodo (Escritório, quarto) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-roupas-identicas/1',true),(2,'2. 2. Agrupar itens por cômodo (Escritório, quarto) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-roupas-identicas/2',false),(3,'3. 2. Agrupar itens por cômodo (Escritório, quarto) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-roupas-identicas/3',false),(4,'4. 2. Agrupar itens por cômodo (Escritório, quarto) (pergunta 10)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-roupas-identicas/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=443 and tipo_treino='Performance Visual' and lower(nome) in (lower('1. Agrupar itens por cômodo (Cozinha, banheiro)'),lower('1. Agrupar itens por cômodo (Cozinha, banheiro)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 443 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='1. Agrupar itens por cômodo (Cozinha, banheiro)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 1. Agrupar itens por cômodo (Cozinha, banheiro) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-transportes-identicos/1',true),(2,'2. 1. Agrupar itens por cômodo (Cozinha, banheiro) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-transportes-identicos/2',false),(3,'3. 1. Agrupar itens por cômodo (Cozinha, banheiro) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-transportes-identicos/3',false),(4,'4. 1. Agrupar itens por cômodo (Cozinha, banheiro) (pergunta 10)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-transportes-identicos/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=444 and tipo_treino='Performance Visual' and lower(nome) in (lower('Agrupar itens por cômodo'),lower('Agrupar itens por cômodo')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 444 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Agrupar itens por cômodo',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>8;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Agrupar itens por cômodo (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-materiais-escolares/1',true),(2,'2. Agrupar itens por cômodo (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-materiais-escolares/2',false),(3,'3. Agrupar itens por cômodo (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-materiais-escolares/3',false),(4,'4. Agrupar itens por cômodo (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-materiais-escolares/4',false),(5,'5. Agrupar itens por cômodo (pergunta 13, pergunta 14, pergunta 15)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-materiais-escolares/5',false),(6,'6. Agrupar itens por cômodo (pergunta 16, pergunta 17, pergunta 18)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-materiais-escolares/6',false),(7,'7. Agrupar itens por cômodo (pergunta 19, pergunta 20)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-materiais-escolares/7',false),(8,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=445 and tipo_treino='Performance Visual' and lower(nome) in (lower('4. COMPLETE O PADRÃO (camaleão, macaco, coruja)'),lower('4. COMPLETE O PADRÃO (camaleão, macaco, coruja)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 445 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='4. COMPLETE O PADRÃO (camaleão, macaco, coruja)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 4. COMPLETE O PADRÃO (camaleão, macaco, coruja) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-moveis-da-casa/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=446 and tipo_treino='Performance Visual' and lower(nome) in (lower('3. COMPLETE O PADRÃO (quadrado, estrela vermelha, panda)'),lower('3. COMPLETE O PADRÃO (quadrado, estrela vermelha, panda)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 446 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='3. COMPLETE O PADRÃO (quadrado, estrela vermelha, panda)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 3. COMPLETE O PADRÃO (quadrado, estrela vermelha, panda) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-itens-do-banheiro/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=447 and tipo_treino='Performance Visual' and lower(nome) in (lower('2. COMPLETE O PADRÃO (CApacete verde, chápeu, capacete amarelo)'),lower('2. COMPLETE O PADRÃO (CApacete verde, chápeu, capacete amarelo)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 447 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='2. COMPLETE O PADRÃO (CApacete verde, chápeu, capacete amarelo)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 2. COMPLETE O PADRÃO (CApacete verde, chápeu, capacete amarelo) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-instrumentos-musicais/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=448 and tipo_treino='Performance Visual' and lower(nome) in (lower('1. COMPLETE O PADRÃO (Bisteca, carne, mel)'),lower('1. COMPLETE O PADRÃO (Bisteca, carne, mel)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 448 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='1. COMPLETE O PADRÃO (Bisteca, carne, mel)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 1. COMPLETE O PADRÃO (Bisteca, carne, mel) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-brinquedos-identicos/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=449 and tipo_treino='Performance Visual' and lower(nome) in (lower('COMPLETE O PADRÃO (Completo)'),lower('COMPLETE O PADRÃO (Completo)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 449 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='COMPLETE O PADRÃO (Completo)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>6;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. COMPLETE O PADRÃO (Completo) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-animais-e-transportes/1',true),(2,'2. COMPLETE O PADRÃO (Completo) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-animais-e-transportes/2',false),(3,'3. COMPLETE O PADRÃO (Completo) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-animais-e-transportes/3',false),(4,'4. COMPLETE O PADRÃO (Completo) (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-animais-e-transportes/4',false),(5,'5. COMPLETE O PADRÃO (Completo) (pergunta 13)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-animais-e-transportes/5',false),(6,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=450 and tipo_treino='Performance Visual' and lower(nome) in (lower('4. padrão (Amarelo verde, amarelo amarelo, vermelho roxo)'),lower('4. padrão (Amarelo verde, amarelo amarelo, vermelho roxo)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 450 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='4. padrão (Amarelo verde, amarelo amarelo, vermelho roxo)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 4. padrão (Amarelo verde, amarelo amarelo, vermelho roxo) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-roupas-e-alimentos/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=451 and tipo_treino='Performance Visual' and lower(nome) in (lower('3. padrão (Roxo roxo, azul amarelo, laranja laranja)'),lower('3. padrão (Roxo roxo, azul amarelo, laranja laranja)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 451 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='3. padrão (Roxo roxo, azul amarelo, laranja laranja)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 3. padrão (Roxo roxo, azul amarelo, laranja laranja) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-cozinha-e-escola/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=452 and tipo_treino='Performance Visual' and lower(nome) in (lower('2. padrão (roxo azul, azul azul, verde roxo)'),lower('2. padrão (roxo azul, azul azul, verde roxo)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 452 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='2. padrão (roxo azul, azul azul, verde roxo)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 2. padrão (roxo azul, azul azul, verde roxo) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-moveis-e-eletronicos/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=453 and tipo_treino='Performance Visual' and lower(nome) in (lower('1. padrão (Vermelho vermelho, laranja vermelho, verde verde)'),lower('1. padrão (Vermelho vermelho, laranja vermelho, verde verde)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 453 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='1. padrão (Vermelho vermelho, laranja vermelho, verde verde)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 1. padrão (Vermelho vermelho, laranja vermelho, verde verde) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-banheiro-e-brinquedos/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=454 and tipo_treino='Performance Visual' and lower(nome) in (lower('padrão'),lower('padrão')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 454 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='padrão',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. padrão (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-musica-e-ferramentas/1',true),(2,'2. padrão (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-musica-e-ferramentas/2',false),(3,'3. padrão (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-musica-e-ferramentas/3',false),(4,'4. padrão (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-categoria-musica-e-ferramentas/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=455 and tipo_treino='Performance Visual' and lower(nome) in (lower('2. Parear Imagem - Função (Cortar, calçar, andar)'),lower('2. Parear Imagem - Função (Cortar, calçar, andar)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 455 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='2. Parear Imagem - Função (Cortar, calçar, andar)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 2. Parear Imagem - Função (Cortar, calçar, andar) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-comodo-cozinha-e-quarto/1',true),(2,'2. 2. Parear Imagem - Função (Cortar, calçar, andar) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-comodo-cozinha-e-quarto/2',false),(3,'3. 2. Parear Imagem - Função (Cortar, calçar, andar) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-comodo-cozinha-e-quarto/3',false),(4,'4. 2. Parear Imagem - Função (Cortar, calçar, andar) (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-comodo-cozinha-e-quarto/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=456 and tipo_treino='Performance Visual' and lower(nome) in (lower('1. Parear Imagem - Função (Comer, beber, vestir)'),lower('1. Parear Imagem - Função (Comer, beber, vestir)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 456 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='1. Parear Imagem - Função (Comer, beber, vestir)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 1. Parear Imagem - Função (Comer, beber, vestir) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-comodo-banheiro-e-sala/1',true),(2,'2. 1. Parear Imagem - Função (Comer, beber, vestir) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-comodo-banheiro-e-sala/2',false),(3,'3. 1. Parear Imagem - Função (Comer, beber, vestir) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-comodo-banheiro-e-sala/3',false),(4,'4. 1. Parear Imagem - Função (Comer, beber, vestir) (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-comodo-banheiro-e-sala/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=457 and tipo_treino='Performance Visual' and lower(nome) in (lower('3. Pareamento imagem - função (Aspirador de pó, rodo, sabonete)'),lower('3. Pareamento imagem - função (Aspirador de pó, rodo, sabonete)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 457 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='3. Pareamento imagem - função (Aspirador de pó, rodo, sabonete)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 3. Pareamento imagem - função (Aspirador de pó, rodo, sabonete) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-comodo-escola-e-rua/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=458 and tipo_treino='Performance Visual' and lower(nome) in (lower('2. Pareamento imagem - função (Shampoo, fio dental, detergente)'),lower('2. Pareamento imagem - função (Shampoo, fio dental, detergente)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 458 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='2. Pareamento imagem - função (Shampoo, fio dental, detergente)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 2. Pareamento imagem - função (Shampoo, fio dental, detergente) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-funcao-comer-e-vestir/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=459 and tipo_treino='Performance Visual' and lower(nome) in (lower('1. Pareamento imagem - função (Pente, sabão em pó e pasta de dente)'),lower('1. Pareamento imagem - função (Pente, sabão em pó e pasta de dente)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 459 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='1. Pareamento imagem - função (Pente, sabão em pó e pasta de dente)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 1. Pareamento imagem - função (Pente, sabão em pó e pasta de dente) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-funcao-beber-e-dormir/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=460 and tipo_treino='Performance Visual' and lower(nome) in (lower('Pareamento Imagem - Função (1)'),lower('Pareamento Imagem - Função (1)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 460 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Pareamento Imagem - Função (1)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>7;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Pareamento Imagem - Função (1) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-funcao-ler-e-tocar-musica/1',true),(2,'2. Pareamento Imagem - Função (1) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-funcao-ler-e-tocar-musica/2',false),(3,'3. Pareamento Imagem - Função (1) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-funcao-ler-e-tocar-musica/3',false),(4,'4. Pareamento Imagem - Função (1) (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-funcao-ler-e-tocar-musica/4',false),(5,'5. Pareamento Imagem - Função (1) (pergunta 13, pergunta 14, pergunta 15)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-funcao-ler-e-tocar-musica/5',false),(6,'6. Pareamento Imagem - Função (1) (pergunta 16)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-por-funcao-ler-e-tocar-musica/6',false),(7,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=461 and tipo_treino='Performance Visual' and lower(nome) in (lower('Parear Imagem - Função (1)'),lower('Parear Imagem - Função (1)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 461 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Parear Imagem - Função (1)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>9;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Parear Imagem - Função (1) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-objetos/1',true),(2,'2. Parear Imagem - Função (1) (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-objetos/2',false),(3,'3. Parear Imagem - Função (1) (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-objetos/3',false),(4,'4. Parear Imagem - Função (1) (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-objetos/4',false),(5,'5. Parear Imagem - Função (1) (pergunta 13, pergunta 14, pergunta 15)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-objetos/5',false),(6,'6. Parear Imagem - Função (1) (pergunta 16, pergunta 17, pergunta 18)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-objetos/6',false),(7,'7. Parear Imagem - Função (1) (pergunta 19, pergunta 20, pergunta 21)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-objetos/7',false),(8,'8. Parear Imagem - Função (1) (pergunta 22, pergunta 23, pergunta 24)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-objetos/8',false),(9,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=462 and tipo_treino='Performance Visual' and lower(nome) in (lower('Pareamento imagem - função'),lower('Pareamento imagem - função')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 462 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Pareamento imagem - função',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>5;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Pareamento imagem - função (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-animais/1',true),(2,'2. Pareamento imagem - função (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-animais/2',false),(3,'3. Pareamento imagem - função (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-animais/3',false),(4,'4. Pareamento imagem - função (pergunta 10)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-animais/4',false),(5,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=463 and tipo_treino='Performance Visual' and lower(nome) in (lower('3. Emparelhamento não Idênticos - (3 Estímulos)'),lower('3. Emparelhamento não Idênticos - (3 Estímulos)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 463 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='3. Emparelhamento não Idênticos - (3 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 3. Emparelhamento não Idênticos - (3 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-roupas/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=464 and tipo_treino='Performance Visual' and lower(nome) in (lower('2. Emparelhamento não Idênticos - (3 Estímulos)'),lower('2. Emparelhamento não Idênticos - (3 Estímulos)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 464 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='2. Emparelhamento não Idênticos - (3 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 2. Emparelhamento não Idênticos - (3 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-transportes/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=465 and tipo_treino='Performance Visual' and lower(nome) in (lower('1. Emparelhamento não Idênticos - (3 Estímulos)'),lower('1. Emparelhamento não Idênticos - (3 Estímulos)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 465 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='1. Emparelhamento não Idênticos - (3 Estímulos)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 1. Emparelhamento não Idênticos - (3 Estímulos) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-cozinha/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=466 and tipo_treino='Performance Visual' and lower(nome) in (lower('PAREAMENTO DE NÃO IDENTICOS'),lower('PAREAMENTO DE NÃO IDENTICOS')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 466 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='PAREAMENTO DE NÃO IDENTICOS',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. PAREAMENTO DE NÃO IDENTICOS (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-igual-escola/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=467 and tipo_treino='Performance Visual' and lower(nome) in (lower('3. Emparelhamento de não idênticos (Bebedor, TV, Teclado, Armário)'),lower('3. Emparelhamento de não idênticos (Bebedor, TV, Teclado, Armário)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 467 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='3. Emparelhamento de não idênticos (Bebedor, TV, Teclado, Armário)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 3. Emparelhamento de não idênticos (Bebedor, TV, Teclado, Armário) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-objetos/1',true),(2,'2. 3. Emparelhamento de não idênticos (Bebedor, TV, Teclado, Armário) (pergunta 4)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-objetos/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=468 and tipo_treino='Performance Visual' and lower(nome) in (lower('2. Emparelhamento de não idênticos (sofá, lâmpada, chuveiro, geladeira)'),lower('2. Emparelhamento de não idênticos (sofá, lâmpada, chuveiro, geladeira)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 468 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='2. Emparelhamento de não idênticos (sofá, lâmpada, chuveiro, geladeira)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 2. Emparelhamento de não idênticos (sofá, lâmpada, chuveiro, geladeira) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-animais/1',true),(2,'2. 2. Emparelhamento de não idênticos (sofá, lâmpada, chuveiro, geladeira) (pergunta 4)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-animais/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=469 and tipo_treino='Performance Visual' and lower(nome) in (lower('1. Emparelhamento de não idênticos (Cadeira, cama, fogão, mesa)'),lower('1. Emparelhamento de não idênticos (Cadeira, cama, fogão, mesa)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 469 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='1. Emparelhamento de não idênticos (Cadeira, cama, fogão, mesa)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 1. Emparelhamento de não idênticos (Cadeira, cama, fogão, mesa) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-alimentos/1',true),(2,'2. 1. Emparelhamento de não idênticos (Cadeira, cama, fogão, mesa) (pergunta 4)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-alimentos/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=470 and tipo_treino='Performance Visual' and lower(nome) in (lower('Cópia de Emparelhamento de não idênticos'),lower('Cópia de Emparelhamento de não idênticos')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 470 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Cópia de Emparelhamento de não idênticos',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Cópia de Emparelhamento de não idênticos (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-roupas/1',true),(2,'2. Cópia de Emparelhamento de não idênticos (pergunta 4)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-roupas/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=471 and tipo_treino='Performance Visual' and lower(nome) in (lower('Emparelhamento não Idênticos -'),lower('Emparelhamento não Idênticos -')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 471 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Emparelhamento não Idênticos -',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>4;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Emparelhamento não Idênticos - (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-transportes/1',true),(2,'2. Emparelhamento não Idênticos - (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-transportes/2',false),(3,'3. Emparelhamento não Idênticos - (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-transportes/3',false),(4,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=472 and tipo_treino='Performance Visual' and lower(nome) in (lower('Emparelhamento de não idênticos'),lower('Emparelhamento de não idênticos')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 472 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Emparelhamento de não idênticos',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Emparelhamento de não idênticos (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-banheiro/1',true),(2,'2. Emparelhamento de não idênticos (pergunta 4)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-identificar-pela-imagem-banheiro/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=473 and tipo_treino='Performance Visual' and lower(nome) in (lower('Emparelhamento de não idênticos'),lower('Emparelhamento de não idênticos')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 473 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Emparelhamento de não idênticos',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Emparelhamento de não idênticos (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-discriminar-cores-e-formas/1',true),(2,'2. Emparelhamento de não idênticos (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-discriminar-cores-e-formas/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=474 and tipo_treino='Performance Visual' and lower(nome) in (lower('PAREAMENTO NÃO IDÊNTICO (3 ESTIMULOS)'),lower('PAREAMENTO NÃO IDÊNTICO (3 ESTIMULOS)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 474 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='PAREAMENTO NÃO IDÊNTICO (3 ESTIMULOS)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. PAREAMENTO NÃO IDÊNTICO (3 ESTIMULOS) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-discriminar-letras-e-numeros/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=475 and tipo_treino='Performance Visual' and lower(nome) in (lower('7. Parear Identicos Brinquedos'),lower('7. Parear Identicos Brinquedos')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 475 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='7. Parear Identicos Brinquedos',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 7. Parear Identicos Brinquedos (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-imagem-e-funcao/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=476 and tipo_treino='Performance Visual' and lower(nome) in (lower('6. Emparelhamento de Objetos da Casa'),lower('6. Emparelhamento de Objetos da Casa')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 476 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='6. Emparelhamento de Objetos da Casa',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 6. Emparelhamento de Objetos da Casa (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-imagem-e-categoria/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=477 and tipo_treino='Performance Visual' and lower(nome) in (lower('5. Emparelhamento de Objetos da Casa'),lower('5. Emparelhamento de Objetos da Casa')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 477 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='5. Emparelhamento de Objetos da Casa',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 5. Emparelhamento de Objetos da Casa (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-imagem-e-comodo/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=478 and tipo_treino='Performance Visual' and lower(nome) in (lower('4. Emparelhamento de Objetos da Casa'),lower('4. Emparelhamento de Objetos da Casa')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 478 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='4. Emparelhamento de Objetos da Casa',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 4. Emparelhamento de Objetos da Casa (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-parear-objeto-e-onde-fica/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=479 and tipo_treino='Performance Visual' and lower(nome) in (lower('3. Pareamento idêntico'),lower('3. Pareamento idêntico')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 479 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='3. Pareamento idêntico',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 3. Pareamento idêntico (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-vivos-e-nao-vivos/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=480 and tipo_treino='Performance Visual' and lower(nome) in (lower('2. Pareamento idêntico.'),lower('2. Pareamento idêntico.')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 480 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='2. Pareamento idêntico.',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 2. Pareamento idêntico. (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-voa-e-nao-voa/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=481 and tipo_treino='Performance Visual' and lower(nome) in (lower('1. Pareamento idêntico. (Perna, coração e pescoço)'),lower('1. Pareamento idêntico. (Perna, coração e pescoço)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 481 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='1. Pareamento idêntico. (Perna, coração e pescoço)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 1. Pareamento idêntico. (Perna, coração e pescoço) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-usa-na-escola-e-em-casa/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=482 and tipo_treino='Performance Visual' and lower(nome) in (lower('Pareamento idêntico. 3'),lower('Pareamento idêntico. 3')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 482 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Pareamento idêntico. 3',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Pareamento idêntico. 3 (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-classificar-usa-para-comer-e-para-brincar/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=483 and tipo_treino='Performance Visual' and lower(nome) in (lower('Emparelhamento de Objetos da Casa'),lower('Emparelhamento de Objetos da Casa')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 483 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Emparelhamento de Objetos da Casa',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>4;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Emparelhamento de Objetos da Casa (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-diferente-categoria/1',true),(2,'2. Emparelhamento de Objetos da Casa (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-diferente-categoria/2',false),(3,'3. Emparelhamento de Objetos da Casa (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-diferente-categoria/3',false),(4,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=484 and tipo_treino='Performance Visual' and lower(nome) in (lower('4. Emparelhar por associação (Fogão, Pente, Carro)'),lower('4. Emparelhar por associação (Fogão, Pente, Carro)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 484 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='4. Emparelhar por associação (Fogão, Pente, Carro)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 4. Emparelhar por associação (Fogão, Pente, Carro) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-encontrar-o-diferente-funcao/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=485 and tipo_treino='Performance Visual' and lower(nome) in (lower('3. Emparelhar por associação (Gol, Chuveiro, Vaso)'),lower('3. Emparelhar por associação (Gol, Chuveiro, Vaso)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 485 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='3. Emparelhar por associação (Gol, Chuveiro, Vaso)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>2;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 3. Emparelhar por associação (Gol, Chuveiro, Vaso) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-memoria-visual-objetos-da-casa/1',true),(2,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=486 and tipo_treino='Performance Visual' and lower(nome) in (lower('Emparelhar por associação'),lower('Emparelhar por associação')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 486 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Emparelhar por associação',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Emparelhar por associação (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-memoria-visual-animais-e-natureza/1',true),(2,'2. Emparelhar por associação (pergunta 4, pergunta 5)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-memoria-visual-animais-e-natureza/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=487 and tipo_treino='Performance Visual' and lower(nome) in (lower('2. Emparelhar por associação (Tampa, Pá, Chave, CAbelo, Borracha)'),lower('2. Emparelhar por associação (Tampa, Pá, Chave, CAbelo, Borracha)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 487 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='2. Emparelhar por associação (Tampa, Pá, Chave, CAbelo, Borracha)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 2. Emparelhar por associação (Tampa, Pá, Chave, CAbelo, Borracha) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-sequencia-visual-objetos-do-dia-a-dia/1',true),(2,'2. 2. Emparelhar por associação (Tampa, Pá, Chave, CAbelo, Borracha) (pergunta 4, pergunta 5)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-sequencia-visual-objetos-do-dia-a-dia/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=488 and tipo_treino='Performance Visual' and lower(nome) in (lower('1. Emparelhar por associação (Colher, Lápis, Pasta de dente, Sabonete, Meia)'),lower('1. Emparelhar por associação (Colher, Lápis, Pasta de dente, Sabonete, Meia)')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 488 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='1. Emparelhar por associação (Colher, Lápis, Pasta de dente, Sabonete, Meia)',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>3;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. 1. Emparelhar por associação (Colher, Lápis, Pasta de dente, Sabonete, Meia) (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-performance-visual-discriminacao-fina/1',true),(2,'2. 1. Emparelhar por associação (Colher, Lápis, Pasta de dente, Sabonete, Meia) (pergunta 4, pergunta 5)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-performance-visual-discriminacao-fina/2',false),(3,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
do $$ declare v_id uuid; v_origem bigint; begin
select id,origem_id into v_id,v_origem from public.biblioteca_treinos where ordem=489 and tipo_treino='Performance Visual' and lower(nome) in (lower('Emparelhar por associação'),lower('Emparelhar por associação')) order by created_at nulls last limit 1;
if v_id is null then raise exception 'Performance Visual ordem 489 nao encontrada pelo nome antigo/original'; end if;
update public.biblioteca_treinos set nome='Emparelhar por associação',updated_at=now() where id=v_id;
delete from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ordem>6;
insert into public.biblioteca_conjuntos(biblioteca_treino_id,origem_id,origem_treino_id,nome,ordem,link_wordwall,ativo,tipo_treino)
select v_id,(select coalesce(max(origem_id),0) from public.biblioteca_conjuntos)+c.ordem,v_origem,c.nome,c.ordem,c.link,c.ativo,'Performance Visual' from (values (1,'1. Emparelhar por associação (pergunta 1, pergunta 2, pergunta 3)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-performance-visual-classificacao-geral/1',true),(2,'2. Emparelhar por associação (pergunta 4, pergunta 5, pergunta 6)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-performance-visual-classificacao-geral/2',false),(3,'3. Emparelhar por associação (pergunta 7, pergunta 8, pergunta 9)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-performance-visual-classificacao-geral/3',false),(4,'4. Emparelhar por associação (pergunta 10, pergunta 11, pergunta 12)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-performance-visual-classificacao-geral/4',false),(5,'5. Emparelhar por associação (pergunta 13)','https://brunoapptreinos.github.io/novos-treinos/#performance-visual-performance-visual-classificacao-geral/5',false),(6,'Clique para avisar o coordenador','https://chat.whatsapp.com/G2ahMIiv7MgG4q79yssZcH',false)) as c(ordem,nome,link,ativo)
on conflict (biblioteca_treino_id,ordem) do update set nome=excluded.nome,link_wordwall=excluded.link_wordwall,ativo=excluded.ativo,tipo_treino=excluded.tipo_treino;
update public.biblioteca_treinos set conjuntos_count=(select count(*) from public.biblioteca_conjuntos where biblioteca_treino_id=v_id),conjunto_ativo=(select nome from public.biblioteca_conjuntos where biblioteca_treino_id=v_id and ativo order by ordem limit 1),updated_at=now() where id=v_id;
end $$;
commit;
select ordem,nome,conjuntos_count from public.biblioteca_treinos where ordem between 439 and 489 and tipo_treino='Performance Visual' order by ordem;
