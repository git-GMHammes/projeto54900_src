/**
 * =========================================================================
 * FILE HEADER — services/v1/eleicoes2024.view.ts
 * =========================================================================
 *
 * PROPOSITO: recursos REST SOMENTE LEITURA do dominio Eleicoes2024 (campanha 2024 de SALVINO OLIVEIRA, VEREADOR 55255, RJ).
 * Espelho de eleicoes2026.view.ts e de app/Config/Routes/Api/v1/Eleicoes2024/:
 *   - Votos1t2tRj/EndPointView.php          (secao a secao, com local de votacao)
 *   - Votos1t2tRjMunicipio/EndPointView.php (soma por municipio e cargo)
 *   - Votos1t2tRjBairro/EndPointView.php    (soma por municipio, bairro e cargo)
 * Acesso: admin logado ou token especial das Eleicoes; sem nenhum dos dois a API responde 401/403.
 *
 * CONSUMIDORES: pages/v1/svg-2026/eleicoes2026.ts (escolhe 2024 ou 2026 pela campanha do candidato). Reexportado por
 * services/v1/index.ts.
 * -------------------------------------------------------------------------
 */

import { createResource } from '@/services/resourceFactory';
import { API_GROUPS } from '@/constants/api';

/** View secao a secao (local, endereco, bairro, zona, secao, votos). */
export const eleicoes2024Votos1t2tRjView = createResource(API_GROUPS.eleicoes2024Votos1t2tRjView, 'v1', {
  mutations: false,
});

/** View agregada por municipio e cargo. */
export const eleicoes2024Votos1t2tRjMunicipioView = createResource(
  API_GROUPS.eleicoes2024Votos1t2tRjMunicipioView,
  'v1',
  { mutations: false },
);

/** View agregada por municipio, bairro e cargo. */
export const eleicoes2024Votos1t2tRjBairroView = createResource(
  API_GROUPS.eleicoes2024Votos1t2tRjBairroView,
  'v1',
  { mutations: false },
);

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 13:10:00
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129124500_salvino_oliveira_plano.json
Objetivo: services de leitura de Eleicoes2024 (secao, municipio, bairro), espelho de eleicoes2026.view.ts.
Proposito: o mapa SVG-2026 da empresa salvino-oliveira compara o mesmo candidato por ano (2024 e 2026).
Ligacoes: grupos em constants/api.ts (eleicoes2024*), rotas em Config/Routes.php, views view_eleicoes_2024_votos_1t_2t_rj[_municipio|_bairro].
Passos: createResource somente leitura para cada grupo; reexport em services/v1/index.ts.
*/
