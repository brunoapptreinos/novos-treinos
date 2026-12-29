-- Classificação dos 74 programas sem tipo (decisões do Bruno 2026-12-28)
-- Banho 201-202 = AVD'S; SOCIAL; MTS 100032/100015; Atenção Plena = AIM. Fictício fora.
-- NÃO aplicado ainda. Trava: só atualiza quem continua sem tipo.
BEGIN;
UPDATE public.biblioteca_treinos SET tipo_treino = 'Emoção' WHERE origem_id = 100199 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Responder Sinais de frustração e dificuldade (Nível 1)
UPDATE public.biblioteca_treinos SET tipo_treino = 'Emoção' WHERE origem_id = 100200 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Responder Sinais de frustração e dificuldade (O que posso fazer quando percebo os sinais?) (Nível 2)
UPDATE public.biblioteca_treinos SET tipo_treino = 'AVD''S' WHERE origem_id = 100201 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Rotina do banho
UPDATE public.biblioteca_treinos SET tipo_treino = 'AVD''S' WHERE origem_id = 100202 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Você sabe tomar banho sozinho?
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100203 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Perguntas bíblicas
UPDATE public.biblioteca_treinos SET tipo_treino = 'SOCIAL' WHERE origem_id = 100204 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Cartões de faz de conta para Anthony
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100205 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Situações e soluções do dia a dia
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100206 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Questionário sobre animais
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100207 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Responder perguntas 1 - CAA (O que quem onde qual o que aconteceu)
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100208 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Discriminação de perguntas 2 (O que, quem, onde, qual, o que aconteceu)
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100209 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Responder a adivinhas simples (Charadas)
UPDATE public.biblioteca_treinos SET tipo_treino = 'SOCIAL' WHERE origem_id = 100210 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Comentário adequado
UPDATE public.biblioteca_treinos SET tipo_treino = 'SOCIAL' WHERE origem_id = 100211 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Perguntas recíprocas em conversas
UPDATE public.biblioteca_treinos SET tipo_treino = 'Português' WHERE origem_id = 100212 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Tópicos para produção de texto
UPDATE public.biblioteca_treinos SET tipo_treino = 'Ouvinte' WHERE origem_id = 100213 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Responder qual é e não é o Rápido x Devagar
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100214 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Responder perguntas simples
UPDATE public.biblioteca_treinos SET tipo_treino = 'Tato' WHERE origem_id = 100215 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Tato o que eles tem em comum
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100216 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Relações de Oposição | Nível 2
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100217 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Relações derivadas 1 (Relógio x tempo e Gelo x frio)
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100218 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Aumentar a Consciência do Momento Presente: Complete a Frase
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100219 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Aumentar a Consciência do Momento Presente: O que Posso Fazer Primeiro?
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100220 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Aumentar a Consciência do Momento Presente: Verdadeiro ou Falso
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100221 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Aumentar a Consciência do Momento Presente: Classificação: Reagir ou Pausar?
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100222 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Aumentar a Consciência do Momento Presente: O que Posso Perceber com Meus Sentidos?
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100223 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Aumentar a Consciência do Momento Presente: Agora ou Pensamento?
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100224 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Aumentar a Consciência do Momento Presente: Complete
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100225 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Favorecer a Flexibilidade Psicológica - Complete a Frase
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100226 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Favorecer a Flexibilidade Psicológica - Pensamento Rígido ou Flexível?
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100227 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Favorecer a Flexibilidade Psicológica - Situações e Possibilidades
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100228 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Promover Comportamentos Guiados por Valores: Verdadeiro ou Falso
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100229 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Promover Comportamentos Guiados por Valores: O que Combina Mais com Meu Valor?
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100230 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Promover Comportamentos Guiados por Valores
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100231 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Melhorar a Autorregulação Emocional Classificação: Ajuda ou Atrapalha?
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100232 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Melhorar a Autorregulação Emocional - Classificação: Verdadeiro ou Falso
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100233 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Melhorar a Autorregulação Emocional - Quiz
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100234 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Melhorar a Autorregulação Emocional
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100235 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Atenção Plena – Melhorar a Autorregulação Emocional - Agora ou Pensamento
UPDATE public.biblioteca_treinos SET tipo_treino = 'AIM' WHERE origem_id = 100236 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Verdadeiro ou Falso: Emoções e decisões - ACT
UPDATE public.biblioteca_treinos SET tipo_treino = 'SOCIAL' WHERE origem_id = 100237 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Comunicação social, conversação e relato de acontecimentos
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100238 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Identificar e responder a diferença entre situações
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100239 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Uso Funcional do Celular — Quem você deve ligar? - Parte 1
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100240 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Uso Funcional do Celular — O que fazer? - Parte 2
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100241 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Números de emergência
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100242 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Perigo ou seguro? Parte 1
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100243 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- O que fazer? Parte 2
UPDATE public.biblioteca_treinos SET tipo_treino = 'SOCIAL' WHERE origem_id = 100244 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Pedir ajuda - Parte 3
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100245 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Resolução de problemas - Identificar o problema - Parte 1
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100246 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Demonstrar segurança em ambientes comunitários
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100247 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Segurança na Internet
UPDATE public.biblioteca_treinos SET tipo_treino = 'Matemática' WHERE origem_id = 100248 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Identificação de dinheiro e compras simples
UPDATE public.biblioteca_treinos SET tipo_treino = 'Matemática' WHERE origem_id = 100249 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Lidando com Dinheiro
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100250 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Utilizar telefone funcionalmente
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100251 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Lavar roupas seguindo instruções
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100252 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Preparação e separação de uma refeição simples
UPDATE public.biblioteca_treinos SET tipo_treino = 'SOCIAL' WHERE origem_id = 100253 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Comunicar limites pessoais
UPDATE public.biblioteca_treinos SET tipo_treino = 'SOCIAL' WHERE origem_id = 100254 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Fazer perguntas
UPDATE public.biblioteca_treinos SET tipo_treino = 'SOCIAL' WHERE origem_id = 100255 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- PUXA CONVERSA
UPDATE public.biblioteca_treinos SET tipo_treino = 'LRFFC' WHERE origem_id = 100256 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Classificação — Onde fica?
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100257 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Perguntas sobre cozinhar ovo com segurança
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100258 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Cozinhar e comer um ovo simplificado
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100259 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Passo a passo fazer arroz simplificado
UPDATE public.biblioteca_treinos SET tipo_treino = 'LRFFC' WHERE origem_id = 100260 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Perguntas sobre ações e objetos correspondentes
UPDATE public.biblioteca_treinos SET tipo_treino = 'Tato' WHERE origem_id = 100003 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Descrever com 3 características
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100006 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Flexibilidade
UPDATE public.biblioteca_treinos SET tipo_treino = 'Cognição' WHERE origem_id = 100008 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Flexibilidade
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100005 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Intraverbal
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100013 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Intraverbal
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100004 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Intraverbal
UPDATE public.biblioteca_treinos SET tipo_treino = 'Intraverbal' WHERE origem_id = 100011 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Intraverbal
UPDATE public.biblioteca_treinos SET tipo_treino = 'MTS' WHERE origem_id = 100032 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- MTS
UPDATE public.biblioteca_treinos SET tipo_treino = 'MTS' WHERE origem_id = 100015 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- MTS
UPDATE public.biblioteca_treinos SET tipo_treino = 'Ouvinte' WHERE origem_id = 100001 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Ouvinte
UPDATE public.biblioteca_treinos SET tipo_treino = 'Tato' WHERE origem_id = 100161 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Tato
UPDATE public.biblioteca_treinos SET tipo_treino = 'Tato' WHERE origem_id = 100022 AND (tipo_treino IS NULL OR btrim(tipo_treino) = ''); -- Tato
COMMIT;
SELECT count(*) AS classificados FROM public.biblioteca_treinos WHERE origem_id IN (100199, 100200, 100201, 100202, 100203, 100204, 100205, 100206, 100207, 100208, 100209, 100210, 100211, 100212, 100213, 100214, 100215, 100216, 100217, 100218, 100219, 100220, 100221, 100222, 100223, 100224, 100225, 100226, 100227, 100228, 100229, 100230, 100231, 100232, 100233, 100234, 100235, 100236, 100237, 100238, 100239, 100240, 100241, 100242, 100243, 100244, 100245, 100246, 100247, 100248, 100249, 100250, 100251, 100252, 100253, 100254, 100255, 100256, 100257, 100258, 100259, 100260, 100003, 100006, 100008, 100005, 100013, 100004, 100011, 100032, 100015, 100001, 100161, 100022) AND tipo_treino IS NOT NULL AND btrim(tipo_treino) <> '';
SELECT tipo_treino, count(*) AS total FROM public.biblioteca_treinos WHERE origem_id IN (100199, 100200, 100201, 100202, 100203, 100204, 100205, 100206, 100207, 100208, 100209, 100210, 100211, 100212, 100213, 100214, 100215, 100216, 100217, 100218, 100219, 100220, 100221, 100222, 100223, 100224, 100225, 100226, 100227, 100228, 100229, 100230, 100231, 100232, 100233, 100234, 100235, 100236, 100237, 100238, 100239, 100240, 100241, 100242, 100243, 100244, 100245, 100246, 100247, 100248, 100249, 100250, 100251, 100252, 100253, 100254, 100255, 100256, 100257, 100258, 100259, 100260, 100003, 100006, 100008, 100005, 100013, 100004, 100011, 100032, 100015, 100001, 100161, 100022) GROUP BY tipo_treino ORDER BY total DESC, tipo_treino;
