// Carrega, em paralelo, as views view_dash_* usadas no dashboard da Home menezes22001 (token especial, sem login).
// Empresa com candidato da campanha 2024 (salvino-oliveira) tambem le as views view_dash_2024_* e soma as linhas.
/*
CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\pages\Home\company\menezes22001\useDashboardData.ts
LINHA ADICIONADA - linha 2 neste arquivo editado: // Empresa com candidato da campanha 2024 (salvino-oliveira) tambem le as views view_dash_2024_* e soma as linhas.
Antes de : // Carrega, em paralelo, as views view_dash_* usadas no dashboard da Home menezes22001 (token especial, sem login).
Depois de : // Falha de qualquer chamada vira estado `error` (a Home nao quebra); `reload` tenta de novo.
Motivo: documentar no cabecalho a leitura das views de 2024.
*/
// Falha de qualquer chamada vira estado `error` (a Home nao quebra); `reload` tenta de novo.

import { useCallback, useEffect, useState } from 'react';

import {
  type DashResumo,
  type DashVotosBairro,
  type DashVotosLocal,
  type DashVotosMunicipio,
  type DashVotosZona,
  fetchDashResumo,
  fetchDashVotosBairro,
  fetchDashVotosLocais,
  fetchDashVotosMunicipio,
  fetchDashVotosZona,
} from '@/services/v1/eleicoes2026.dash';
/*
CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\pages\Home\company\menezes22001\useDashboardData.ts
LINHA ADICIONADA - linha 38 neste arquivo editado: import { fetchDashResumo2024, fetchDashVotosBairro2024, fetchDashVotosLocais2024, fetchDashVotosMunicipio2024, fetchDashVotosZona2024 } from '@/services/v1/eleicoes2024.dash';
Antes de : } from '@/services/v1/eleicoes2026.dash';
Depois de : (linha em branco, seguida de) import { anoDe, CANDIDATOS_2024, CARGOS, ehCandidatoExibido } from './dashFormat';
LINHA ALTERADA - linha 40 neste arquivo editado:
Era : import { CARGOS, ehCandidatoExibido } from './dashFormat';
Ficou : import { anoDe, CANDIDATOS_2024, CARGOS, ehCandidatoExibido } from './dashFormat';
Motivo: empresa com candidato de 2024 (salvino-oliveira) le tambem as views view_dash_2024_* e soma as linhas as de 2026.
*/
import { fetchDashResumo2024, fetchDashVotosBairro2024, fetchDashVotosLocais2024, fetchDashVotosMunicipio2024, fetchDashVotosZona2024 } from '@/services/v1/eleicoes2024.dash';

import { anoDe, CANDIDATOS_2024, CARGOS, ehCandidatoExibido } from './dashFormat';

export interface DashboardData {
  resumo: DashResumo[];
  municipios: DashVotosMunicipio[];
  zonas: DashVotosZona[];
  bairros: DashVotosBairro[];
  locais: DashVotosLocal[];
  carregadoEm: Date;
}

export type DashboardState =
  | { status: 'loading' }
  | { status: 'error'; message: string }
  | { status: 'ok'; data: DashboardData };

export function useDashboardData(): { state: DashboardState; reload: () => void } {
  const [state, setState] = useState<DashboardState>({ status: 'loading' });
  const [tick, setTick] = useState(0);

  useEffect(() => {
    let cancelled = false;
    setState({ status: 'loading' });
    /*
    CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
    Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\pages\Home\company\menezes22001\useDashboardData.ts
    BLOCO ADICIONADO - 12 linhas (83 a 94 neste arquivo editado): leitura de 2024 (com2024, alvos2024, vazio, Promise.all de 2024); a primeira:     const com2024 = CANDIDATOS_2024.length > 0;
    Antes de :     setState({ status: 'loading' });
    Depois de :     Promise.all([
    LINHA ALTERADA - linha 100 neste arquivo editado:
    Era :       fetchDashVotosLocais(CARGOS.map((c) => ({ cargo: c.key, numero: c.numero }))),
    Ficou :       fetchDashVotosLocais(alvos2026),
    BLOCO ADICIONADO - 1 linha (101 neste arquivo editado):       dados2024,
    Antes de :       fetchDashVotosLocais(...)   (linha alterada acima)
    Depois de :     ])
    LINHA ALTERADA - linha 103 neste arquivo editado:
    Era :       .then(([resumo, municipios, zonas, bairros, locais]) => {
    Ficou :       .then(([resumo26, municipios26, zonas26, bairros26, locais26, [resumo24, municipios24, zonas24, bairros24, locais24]]) => {
    BLOCO ADICIONADO - 5 linhas (104 a 108 neste arquivo editado): soma das linhas de 2026 e 2024; a primeira:         const resumo = [...resumo26, ...resumo24];
    Antes de :       .then(([resumo26, ...   (linha alterada acima)
    Depois de :         if (cancelled) return;
    Motivo: candidatos de 2024 vem das views de 2024; 55255/VEREADOR nao colide com os candidatos de 2026 (cargo + numero), entao as linhas sao somadas e o filtro por empresa segue igual. Empresas sem 2024 nao fazem chamada extra.
    */
    const com2024 = CANDIDATOS_2024.length > 0;
    const alvos2024 = CANDIDATOS_2024.map((c) => ({ cargo: c.key, numero: c.numero }));
    const vazio = <T,>(): Promise<T[]> => Promise.resolve([]);
    const dados2024 = Promise.all([
      com2024 ? fetchDashResumo2024() : vazio<DashResumo>(),
      com2024 ? fetchDashVotosMunicipio2024() : vazio<DashVotosMunicipio>(),
      com2024 ? fetchDashVotosZona2024() : vazio<DashVotosZona>(),
      com2024 ? fetchDashVotosBairro2024() : vazio<DashVotosBairro>(),
      com2024 ? fetchDashVotosLocais2024(alvos2024) : vazio<DashVotosLocal>(),
    ]);
    // Locais de 2026: so os candidatos da campanha 2026 (os de 2024 vem de dados2024).
    const alvos2026 = CARGOS.filter((c) => anoDe(c) !== 2024).map((c) => ({ cargo: c.key, numero: c.numero }));
    Promise.all([
      fetchDashResumo(),
      fetchDashVotosMunicipio(),
      fetchDashVotosZona(),
      fetchDashVotosBairro(),
      fetchDashVotosLocais(alvos2026),
      dados2024,
    ])
      .then(([resumo26, municipios26, zonas26, bairros26, locais26, [resumo24, municipios24, zonas24, bairros24, locais24]]) => {
        const resumo = [...resumo26, ...resumo24];
        const municipios = [...municipios26, ...municipios24];
        const zonas = [...zonas26, ...zonas24];
        const bairros = [...bairros26, ...bairros24];
        const locais = [...locais26, ...locais24];
        if (cancelled) return;
        // As views trazem todos os candidatos; cada empresa mostra so os seus (cargo + numero).
        const so = <T extends { cargo: string; numero: string }>(linhas: T[]): T[] => linhas.filter((l) => ehCandidatoExibido(l.cargo, l.numero));
        setState({
          status: 'ok',
          data: {
            resumo: so(resumo),
            municipios: so(municipios),
            zonas: so(zonas),
            bairros: so(bairros),
            locais: so(locais),
            carregadoEm: new Date(),
          },
        });
      })
      .catch((e: unknown) => {
        if (cancelled) return;
        setState({ status: 'error', message: e instanceof Error ? e.message : 'Falha ao carregar os dados.' });
      });
    return () => {
      cancelled = true;
    };
  }, [tick]);

  const reload = useCallback(() => {
    setTick((n) => n + 1);
  }, []);

  return { state, reload };
}
