/**
 * =========================================================================
 * FILE HEADER — services/v1/eleicoes2024.dash.ts
 * =========================================================================
 *
 * PROPOSITO: eleitorado (e votos) por municipio e por bairro da campanha 2024 (views view_dash_2024_votos_municipio e
 * view_dash_2024_votos_bairro), usado no mapa SVG-2026 para o "% do eleitorado". Espelho dos fetchDashVotosMunicipio e
 * fetchDashVotosBairro de eleicoes2026.dash.ts; os tipos de retorno sao os mesmos. Leitura GET get-no-pagination com o
 * token especial das Eleicoes (eleicoes2026.public.ts).
 *   - A API devolve numeros como texto: aqui tudo vira number/string tipado (nenhum `any`).
 *
 * Tambem resumo, zona e local de votacao de 2024 (view_dash_2024_resumo_geral, _votos_zona, _votos_local_votacao), somados
 * aos de 2026 no dashboard da Home salvino-oliveira.
 *
 * CONSUMIDORES: pages/v1/svg-2026/eleicoes2026.ts e pages/Home/company/menezes22001/useDashboardData.ts.
 * -------------------------------------------------------------------------
 */

/*
CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2024.dash.ts
BLOCO ADICIONADO - 3 linhas (12 a 14 neste arquivo editado), no cabecalho:  * Tambem resumo, zona e local de votacao de 2024 (view_dash_2024_resumo_geral, _votos_zona, _votos_local_votacao), somados
Antes de :  *   (linha 11, linha vazia do cabecalho)
Depois de :  * CONSUMIDORES: pages/v1/svg-2026/eleicoes2026.ts e pages/Home/company/menezes22001/useDashboardData.ts.
LINHA ALTERADA - linha 15 neste arquivo editado:
Era :  * CONSUMIDORES: pages/v1/svg-2026/eleicoes2026.ts.
Ficou :  * CONSUMIDORES: pages/v1/svg-2026/eleicoes2026.ts e pages/Home/company/menezes22001/useDashboardData.ts.
Motivo: documentar no cabecalho as leituras novas de 2024 e o novo consumidor (dashboard da Home salvino-oliveira).
*/
import { API_GROUPS } from '@/constants/api';
/*
CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2024.dash.ts
LINHA ALTERADA - linha 39 neste arquivo editado:
Era : import type { DashVotosBairro, DashVotosMunicipio } from '@/services/v1/eleicoes2026.dash';
Ficou : import type { AlvoCandidato, DashResumo, DashVotosBairro, DashVotosLocal, DashVotosMunicipio, DashVotosZona } from '@/services/v1/eleicoes2026.dash';
Motivo: as 3 leituras novas de 2024 devolvem os mesmos tipos do dashboard de 2026.
*/
import type { AlvoCandidato, DashResumo, DashVotosBairro, DashVotosLocal, DashVotosMunicipio, DashVotosZona } from '@/services/v1/eleicoes2026.dash';
import { eleicoesPublicGet } from '@/services/v1/eleicoes2026.public';
import type { QueryParams } from '@/types/api';
import { normalizeList } from '@/utils/apiResult';

type Raw = Record<string, unknown>;

const num = (v: unknown): number => {
  const n = Number(v);
  return Number.isFinite(n) ? n : 0;
};
const txt = (v: unknown): string => (typeof v === 'string' ? v : typeof v === 'number' ? String(v) : '');

async function fetchRows(group: string, params?: QueryParams): Promise<Raw[]> {
  const raw = await eleicoesPublicGet(group, 'get-no-pagination', params);
  return normalizeList<Raw>(raw).rows;
}

/** Votos e eleitorado de 2024 por municipio e cargo (view_dash_2024_votos_municipio). */
export async function fetchDashVotosMunicipio2024(): Promise<DashVotosMunicipio[]> {
  const rows = await fetchRows(API_GROUPS.eleicoes2024DashVotosMunicipioView, { sort: 'qt_votos', order: 'desc' });
  return rows.map((r) => ({
    cd: txt(r.cd_municipio),
    nome: txt(r.nm_municipio),
    cargo: txt(r.ds_cargo),
    numero: txt(r.nr_votavel),
    votos: num(r.qt_votos),
    eleitores: num(r.qt_eleitores),
    pctEleitorado: num(r.pct_votos_eleitorado),
    pctEstado: num(r.pct_votos_estado),
  }));
}

/** Votos e eleitorado de 2024 por bairro e cargo (view_dash_2024_votos_bairro). */
export async function fetchDashVotosBairro2024(): Promise<DashVotosBairro[]> {
  const rows = await fetchRows(API_GROUPS.eleicoes2024DashVotosBairroView, { sort: 'qt_votos', order: 'desc' });
  return rows.map((r) => ({
    cd: txt(r.cd_municipio),
    municipio: txt(r.nm_municipio),
    bairro: txt(r.nm_bairro),
    cargo: txt(r.ds_cargo),
    numero: txt(r.nr_votavel),
    votos: num(r.qt_votos),
    eleitores: num(r.qt_eleitores),
    pctEleitorado: num(r.pct_votos_eleitorado),
  }));
}

/*
CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\eleicoes2024.dash.ts
BLOCO ADICIONADO - 59 linhas (95 a 153 neste arquivo editado): fetchDashResumo2024, fetchDashVotosZona2024 e fetchDashVotosLocais2024; a primeira: export async function fetchDashResumo2024(): Promise<DashResumo[]> {
Antes de : }   (fim de fetchDashVotosBairro2024)
Depois de : (fim do arquivo)
Motivo: o dashboard da Home salvino-oliveira soma a campanha 2024 aos dados de 2026; faltavam resumo, zona e local de votacao de 2024.
*/
/** Resumo da campanha 2024 por cargo/candidato, com o eleitorado do municipio da candidatura (view_dash_2024_resumo_geral). */
export async function fetchDashResumo2024(): Promise<DashResumo[]> {
  const rows = await fetchRows(API_GROUPS.eleicoes2024DashResumoGeralView);
  return rows.map((r) => ({
    cargo: txt(r.ds_cargo),
    numero: txt(r.nr_votavel),
    votos: num(r.qt_votos),
    secoesComVoto: num(r.qt_secoes_com_voto),
    eleitores: num(r.qt_eleitores),
    secoes: num(r.qt_secoes),
    locais: num(r.qt_locais_votacao),
    municipios: num(r.qt_municipios),
    zonas: num(r.qt_zonas),
    bairros: num(r.qt_bairros),
    pctEleitorado: num(r.pct_votos_eleitorado),
  }));
}

/** Votos e eleitorado de 2024 por municipio, zona e cargo (view_dash_2024_votos_zona). */
export async function fetchDashVotosZona2024(): Promise<DashVotosZona[]> {
  const rows = await fetchRows(API_GROUPS.eleicoes2024DashVotosZonaView, { sort: 'qt_votos', order: 'desc' });
  return rows.map((r) => ({
    cd: txt(r.cd_municipio),
    nome: txt(r.nm_municipio),
    zona: txt(r.nr_zona),
    cargo: txt(r.ds_cargo),
    numero: txt(r.nr_votavel),
    votos: num(r.qt_votos),
    eleitores: num(r.qt_eleitores),
    pctEleitorado: num(r.pct_votos_eleitorado),
  }));
}

/** Os 600 locais de votacao de 2024 com mais votos de CADA candidato informado (view_dash_2024_votos_local_votacao). */
export async function fetchDashVotosLocais2024(alvos: readonly AlvoCandidato[]): Promise<DashVotosLocal[]> {
  const porCargo = await Promise.all(
    alvos.map(async ({ cargo, numero }) => {
      const raw = await eleicoesPublicGet(API_GROUPS.eleicoes2024DashVotosLocalVotacaoView, 'search', {
        'filters[ds_cargo]': cargo,
        'filters[nr_votavel]': numero,
        sort: 'qt_votos',
        order: 'desc',
        limit: 600,
      });
      return normalizeList<Raw>(raw).rows;
    }),
  );
  return porCargo.flat().map((r) => ({
    municipio: txt(r.nm_municipio),
    zona: txt(r.nr_zona),
    local: txt(r.nm_local_votacao),
    bairro: txt(r.nm_bairro),
    cargo: txt(r.ds_cargo),
    numero: txt(r.nr_votavel),
    votos: num(r.qt_votos),
    eleitores: num(r.qt_eleitores),
    pctEleitorado: num(r.pct_votos_eleitorado),
  }));
}
