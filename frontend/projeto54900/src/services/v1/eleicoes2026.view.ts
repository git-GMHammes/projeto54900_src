/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2026.view.ts
LINHA ALTERADA - linha 32 neste arquivo editado:
Era :  *   - Candidato22001/EndPointView.php          (secao a secao, com local de votacao)
Ficou :  *   - Votos1t2tRj/EndPointView.php          (secao a secao, com local de votacao)
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2026.view.ts
LINHA ALTERADA - linha 33 neste arquivo editado:
Era :  *   - Candidato22001Municipio/EndPointView.php (soma por municipio e cargo)
Ficou :  *   - Votos1t2tRjMunicipio/EndPointView.php (soma por municipio e cargo)
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2026.view.ts
LINHA ALTERADA - linha 34 neste arquivo editado:
Era :  *   - Candidato22001Bairro/EndPointView.php    (soma por municipio, bairro e cargo)
Ficou :  *   - Votos1t2tRjBairro/EndPointView.php    (soma por municipio, bairro e cargo)
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * =========================================================================
 * FILE HEADER — services/v1/eleicoes2026.view.ts
 * =========================================================================
 *
 * PROPOSITO: recursos REST SOMENTE LEITURA do dominio Eleicoes2026 (votos do
 * candidato 22001, RJ). Espelho de app/Config/Routes/Api/v1/Eleicoes2026/:
 *   - Votos1t2tRj/EndPointView.php          (secao a secao, com local de votacao)
 *   - Votos1t2tRjMunicipio/EndPointView.php (soma por municipio e cargo)
 *   - Votos1t2tRjBairro/EndPointView.php    (soma por municipio, bairro e cargo)
 * Acesso: admin logado ou token especial das Eleicoes (eleicoes2026.public.ts); sem nenhum dos dois a API responde 401/403.
 *
 * CONSUMIDORES: pages/v1/svg-2026 (mapa Eleicoes 2026). Reexportado por
 * services/v1/index.ts.
 * -------------------------------------------------------------------------
 */

import { createResource } from '@/services/resourceFactory';
import { API_GROUPS } from '@/constants/api';

/** View secao a secao (local, endereco, zona, secao, votos). */
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2026.view.ts
LINHA ALTERADA - linha 54 neste arquivo editado:
Era : export const eleicoes2026Candidato22001View = createResource(API_GROUPS.eleicoes2026Candidato22001View, 'v1', {
Ficou : export const eleicoes2026Votos1t2tRjView = createResource(API_GROUPS.eleicoes2026Votos1t2tRjView, 'v1', {
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
export const eleicoes2026Votos1t2tRjView = createResource(API_GROUPS.eleicoes2026Votos1t2tRjView, 'v1', {
  mutations: false,
});

/** View agregada por municipio e cargo. */
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2026.view.ts
LINHA ALTERADA - linha 75 neste arquivo editado:
Era : export const eleicoes2026Candidato22001MunicipioView = createResource(
Ficou : export const eleicoes2026Votos1t2tRjMunicipioView = createResource(
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2026.view.ts
LINHA ALTERADA - linha 76 neste arquivo editado:
Era :   API_GROUPS.eleicoes2026Candidato22001MunicipioView,
Ficou :   API_GROUPS.eleicoes2026Votos1t2tRjMunicipioView,
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
export const eleicoes2026Votos1t2tRjMunicipioView = createResource(
  API_GROUPS.eleicoes2026Votos1t2tRjMunicipioView,
  'v1',
  { mutations: false },
);

/** View agregada por municipio, bairro e cargo. */
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2026.view.ts
LINHA ALTERADA - linha 98 neste arquivo editado:
Era : export const eleicoes2026Candidato22001BairroView = createResource(
Ficou : export const eleicoes2026Votos1t2tRjBairroView = createResource(
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2026.view.ts
LINHA ALTERADA - linha 99 neste arquivo editado:
Era :   API_GROUPS.eleicoes2026Candidato22001BairroView,
Ficou :   API_GROUPS.eleicoes2026Votos1t2tRjBairroView,
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
export const eleicoes2026Votos1t2tRjBairroView = createResource(
  API_GROUPS.eleicoes2026Votos1t2tRjBairroView,
  'v1',
  { mutations: false },
);
