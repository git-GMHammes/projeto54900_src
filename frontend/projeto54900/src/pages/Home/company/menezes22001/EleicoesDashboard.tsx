// Dashboard de Eleicoes 2026 (RJ) da Home da empresa menezes22001: KPIs, medidores, ranking de municipios, treemap,
// rosca, mapa de calor, dispersao de locais e tabela de bairros. Dados das views view_dash_* (token especial, sem
// login). Cargo e metrica sao filtros do painel todo. Documentacao: markdown/geral/README_dashboard_eleicoes.md.

import { useMemo, useState, type ReactNode } from 'react';

import EChart from '@/components/charts/EChart';

import { donutBuild, gaugeBuild, heatmapBuild, type Metrica, scatterBuild, topMunicipiosBuild, treemapBuild } from './chartOptions';
/*
CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\pages\Home\company\menezes22001\EleicoesDashboard.tsx
LINHA ALTERADA - linha 18 neste arquivo editado:
Era : import { CARGO_INICIAL, CARGOS, type Cargo, fmtInt, fmtPct, idDe } from './dashFormat';
Ficou : import { CAMPANHAS, CARGO_INICIAL, CARGOS, type Cargo, fmtInt, fmtPct, idDe } from './dashFormat';
Motivo: o cabecalho passa a mostrar os anos das campanhas exibidas pela empresa (2024 e 2026 na salvino-oliveira).
*/
import { CAMPANHAS, CARGO_INICIAL, CARGOS, type Cargo, fmtInt, fmtPct, idDe } from './dashFormat';
import KpiCard from './KpiCard';
import RankingBairros from './RankingBairros';
import { useDashboardData } from './useDashboardData';

interface PanelProps {
  title: string;
  subtitle?: string;
  actions?: ReactNode;
  children: ReactNode;
}

function Panel({ title, subtitle, actions, children }: PanelProps) {
  return (
    <div className="card h-100 border-0 shadow-sm">
      <div className="card-body">
        <div className="d-flex flex-wrap justify-content-between align-items-start gap-2 mb-3">
          <div>
            <h2 className="h6 fw-bold mb-0">{title}</h2>
            {subtitle ? <div className="small text-body-secondary">{subtitle}</div> : null}
          </div>
          {actions}
        </div>
        {children}
      </div>
    </div>
  );
}

function Skeleton() {
  return (
    <div className="placeholder-glow" aria-busy="true">
      <div className="row g-3 mb-3">
        {Array.from({ length: 6 }, (_, i) => (
          <div key={i} className="col-6 col-lg-4 col-xxl">
            <span className="placeholder col-12 rounded-3" style={{ height: 92 }} />
          </div>
        ))}
      </div>
      <div className="row g-3">
        {Array.from({ length: 4 }, (_, i) => (
          <div key={i} className="col-lg-6">
            <span className="placeholder col-12 rounded-3" style={{ height: 340 }} />
          </div>
        ))}
      </div>
    </div>
  );
}

export default function EleicoesDashboard() {
  const { state, reload } = useDashboardData();
  const [cargo, setCargo] = useState<Cargo>(CARGO_INICIAL);
  const [metrica, setMetrica] = useState<Metrica>('votos');

  const data = state.status === 'ok' ? state.data : null;

  const gauge = useMemo(() => (data ? gaugeBuild(data.resumo) : null), [data]);
  const top = useMemo(() => (data ? topMunicipiosBuild(data.municipios, cargo, metrica) : null), [data, cargo, metrica]);
  const treemap = useMemo(() => (data ? treemapBuild(data.bairros, cargo) : null), [data, cargo]);
  const donut = useMemo(() => (data ? donutBuild(data.municipios, cargo) : null), [data, cargo]);
  const heatmap = useMemo(() => (data ? heatmapBuild(data.zonas) : null), [data]);
  const scatter = useMemo(() => (data ? scatterBuild(data.locais) : null), [data]);

  const resumoDe = (id: Cargo) => data?.resumo.find((r) => idDe(r.cargo, r.numero) === id);
  /*
  CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
  Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\pages\Home\company\menezes22001\EleicoesDashboard.tsx
  LINHA ALTERADA - linha 97 neste arquivo editado:
  Era :   // Base do eleitorado (mesma para todos): o primeiro candidato exibido que tem resumo.
  Ficou :   // Base do eleitorado: a do candidato selecionado (2024 = municipio da candidatura; 2026 = estado); senao o primeiro com resumo.
  LINHA ALTERADA - linha 98 neste arquivo editado:
  Era :   const base = CARGOS.map((c) => resumoDe(c.id)).find((r) => r !== undefined);
  Ficou :   const base = resumoDe(cargo) ?? CARGOS.map((c) => resumoDe(c.id)).find((r) => r !== undefined);
  BLOCO ADICIONADO - 3 linhas (99 a 101 neste arquivo editado): comentario, anosTexto e subtituloEleitorado; a segunda:   const anosTexto = CAMPANHAS.join(' e ');
  Antes de :   const base = resumoDe(cargo) ?? ...   (linha alterada acima)
  Depois de :   const principal = CARGOS.find((c) => c.principal);
  Motivo: com duas campanhas o eleitorado difere por ano; nas demais empresas todas as linhas tem a mesma base, entao o resultado nao muda.
  */
  // Base do eleitorado: a do candidato selecionado (2024 = municipio da candidatura; 2026 = estado); senao o primeiro com resumo.
  const base = resumoDe(cargo) ?? CARGOS.map((c) => resumoDe(c.id)).find((r) => r !== undefined);
  // Anos das campanhas exibidas (ex.: "2024 e 2026") e subtitulo do medidor conforme a base de cada ano.
  const anosTexto = CAMPANHAS.join(' e ');
  const subtituloEleitorado = CAMPANHAS.length > 1 ? 'Quanto do eleitorado votou em cada campanha (2024: município da candidatura; 2026: estado)' : 'Quanto do eleitorado do estado votou em cada candidatura';
  const principal = CARGOS.find((c) => c.principal);
  // Texto do cabecalho conforme os cargos exibidos pela empresa (ex.: "A (Presidente), B (Governador) e C (...)").
  const descricoes = CARGOS.map((c) => c.descricao);
  const candidatosTexto =
    descricoes.length > 1 ? `${descricoes.slice(0, -1).join(', ')} e ${descricoes[descricoes.length - 1] ?? ''}` : (descricoes[0] ?? '');
  const cargoAtual = CARGOS.find((c) => c.id === cargo);

  return (
    <div className="container-fluid py-4">
      <div className="rounded-4 p-4 p-lg-5 mb-4 text-white bg-gradient shadow" style={{ backgroundColor: '#1d2b64' }}>
        <div className="row align-items-center g-3">
          <div className="col-lg-8">
            <div className="text-uppercase small fw-semibold opacity-75">
              <i className="bi bi-bar-chart-line-fill me-2" aria-hidden="true" />
              {/*
              CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
              Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\pages\Home\company\menezes22001\EleicoesDashboard.tsx
              LINHA ALTERADA - linha 127 neste arquivo editado:
              Era :               Painel eleitoral · Rio de Janeiro · 1º turno 2026
              Ficou :               Painel eleitoral · Rio de Janeiro · 1º turno {anosTexto}
              LINHA ALTERADA - linha 129 neste arquivo editado:
              Era :             <h1 className="display-6 fw-bold my-2">Sistema Eleitoral 2026</h1>
              Ficou :             <h1 className="display-6 fw-bold my-2">Sistema Eleitoral {anosTexto}</h1>
              Motivo: o titulo mostra os anos das campanhas da empresa (2026 nas demais; 2024 e 2026 na salvino-oliveira).
              */}
              Painel eleitoral · Rio de Janeiro · 1º turno {anosTexto}
            </div>
            <h1 className="display-6 fw-bold my-2">Sistema Eleitoral {anosTexto}</h1>
            <p className="mb-0 opacity-75">
              Votação de {candidatosTexto} cruzada com o eleitorado de {base ? fmtInt(base.municipios) : '—'} municípios, {base ? fmtInt(base.zonas) : '—'} zonas e{' '}
              {base ? fmtInt(base.locais) : '—'} locais de votação.
            </p>
          </div>
          <div className="col-lg-4 text-lg-end">
            <div className="btn-group" role="group" aria-label="Cargo">
              {CARGOS.map((c) => (
                <button
                  key={c.id}
                  type="button"
                  className={`btn ${cargo === c.id ? 'btn-light' : 'btn-outline-light'}`}
                  onClick={() => {
                    setCargo(c.id);
                  }}
                >
                  {c.label}
                </button>
              ))}
            </div>
            <div className="small opacity-75 mt-2">{cargoAtual?.candidato}</div>
            {principal && cargoAtual?.id !== principal.id ? <div className="small opacity-75">Candidato principal: {principal.label}</div> : null}
          </div>
        </div>
      </div>

      {state.status === 'loading' ? <Skeleton /> : null}

      {state.status === 'error' ? (
        <div className="alert alert-danger d-flex justify-content-between align-items-center" role="alert">
          <span>Não foi possível carregar o painel: {state.message}</span>
          <button type="button" className="btn btn-sm btn-outline-danger" onClick={reload}>
            Tentar de novo
          </button>
        </div>
      ) : null}

      {data && gauge && top && treemap && donut && heatmap && scatter ? (
        <>
          <div className="row g-3 mb-3">
            <div className="col-6 col-lg-4 col-xxl">
              <KpiCard icon="bi-people-fill" label="Eleitores" value={base?.eleitores ?? 0} hint={`${fmtInt(base?.secoes ?? 0)} seções`} />
            </div>
            {CARGOS.map((c) => {
              const r = resumoDe(c.id);
              return (
                <div key={c.id} className="col-6 col-lg-4 col-xxl">
                  <KpiCard icon={c.icon} label={`Votos ${c.label}`} value={r?.votos ?? 0} tone={c.tone} hint={`${fmtPct(r?.pctEleitorado ?? 0)} do eleitorado`} />
                </div>
              );
            })}
            <div className="col-6 col-lg-4 col-xxl">
              <KpiCard icon="bi-geo-alt-fill" label="Municípios" value={base?.municipios ?? 0} tone="success" hint={`${fmtInt(base?.bairros ?? 0)} bairros`} />
            </div>
            <div className="col-6 col-lg-4 col-xxl">
              <KpiCard icon="bi-diagram-3-fill" label="Zonas eleitorais" value={base?.zonas ?? 0} tone="danger" hint={`${fmtInt(base?.secoesComVoto ?? 0)} seções com voto`} />
            </div>
            <div className="col-6 col-lg-4 col-xxl">
              <KpiCard icon="bi-building-fill" label="Locais de votação" value={base?.locais ?? 0} tone="secondary" />
            </div>
          </div>

          <div className="row g-3 mb-3">
            <div className="col-lg-5">
              {/*
              CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
              Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\pages\Home\company\menezes22001\EleicoesDashboard.tsx
              LINHA ALTERADA - linha 202 neste arquivo editado:
              Era :               <Panel title="Votos sobre o eleitorado" subtitle="Quanto do eleitorado do estado votou em cada candidatura">
              Ficou :               <Panel title="Votos sobre o eleitorado" subtitle={subtituloEleitorado}>
              Motivo: com duas campanhas a base do eleitorado e o municipio (2024) e o estado (2026); o subtitulo informa isso.
              */}
              <Panel title="Votos sobre o eleitorado" subtitle={subtituloEleitorado}>
                <EChart build={gauge} height={300} />
              </Panel>
            </div>
            <div className="col-lg-7">
              <Panel
                title="Maiores municípios"
                subtitle={`Top 10 · ${cargoAtual?.label ?? ''}`}
                actions={
                  <div className="btn-group btn-group-sm" role="group" aria-label="Métrica">
                    <button type="button" className={`btn ${metrica === 'votos' ? 'btn-primary' : 'btn-outline-primary'}`} onClick={() => { setMetrica('votos'); }}>
                      Votos
                    </button>
                    <button type="button" className={`btn ${metrica === 'pct' ? 'btn-primary' : 'btn-outline-primary'}`} onClick={() => { setMetrica('pct'); }}>
                      % do eleitorado
                    </button>
                  </div>
                }
              >
                <EChart build={top} height={300} />
              </Panel>
            </div>
          </div>

          <div className="row g-3 mb-3">
            <div className="col-lg-8">
              <Panel title="Mapa de votos: município › bairro" subtitle="Clique num município para entrar; use o caminho abaixo para voltar">
                <EChart build={treemap} height={420} />
              </Panel>
            </div>
            <div className="col-lg-4">
              <Panel title="Participação dos municípios" subtitle="Peso de cada município no total de votos">
                <EChart build={donut} height={420} />
              </Panel>
            </div>
          </div>

          <div className="row g-3 mb-3">
            <div className="col-lg-5">
              <Panel title="Força por zona eleitoral" subtitle="20 maiores zonas · cor relativa ao melhor resultado do cargo">
                <EChart build={heatmap} height={520} />
              </Panel>
            </div>
            <div className="col-lg-7">
              <Panel title="Locais de votação" subtitle="600 maiores locais de cada cargo · eleitores x votos · role para ampliar">
                <EChart build={scatter} height={520} />
              </Panel>
            </div>
          </div>

          <div className="row g-3">
            <div className="col-12">
              <Panel title="Ranking de bairros" subtitle={`${cargoAtual?.label ?? ''} · todos os bairros com voto`}>
                <RankingBairros rows={data.bairros} cargo={cargo} />
              </Panel>
            </div>
          </div>

          <p className="small text-body-secondary text-end mt-3 mb-0">
            Atualizado em {data.carregadoEm.toLocaleString('pt-BR')} · fonte: views view_dash_* (dados importados do TSE)
          </p>
        </>
      ) : null}
    </div>
  );
}
