// Home (landing page) da empresa `salvino-oliveira` (Salvino Oliveira): uma Home unica com o dashboard eleitoral da
// menezes22001 (pages/Home/company/menezes22001) e as duas campanhas do mesmo candidato no mesmo painel, definidas em
// dashFormat.ts (CANDIDATOS_POR_EMPRESA): Campanha 2024 (Vereador 55255, views view_dash_2024_*) e Campanha 2026
// (Deputado Federal 5525, principal, views view_dash_*). Token especial das Eleicoes, sem login.

import EleicoesDashboard from '@/pages/Home/company/menezes22001/EleicoesDashboard';

export default function SalvinoOliveiraHome() {
  return <EleicoesDashboard />;
}

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129130737_home_salvino_2024_2026_plano.json
Objetivo: Home unica da empresa salvino-oliveira com o dashboard eleitoral das campanhas 2024 e 2026.
Proposito: a empresa abria os cards da default; agora abre o painel eleitoral comparando Salvino 2024 (VEREADOR 55255) e 2026 (DEPUTADO FEDERAL 5525).
Ligacoes: registrada em companyHomes.ts (slug salvino-oliveira); usa EleicoesDashboard, dashFormat.ts (entrada salvino-oliveira), useDashboardData.ts
(soma views 2024 e 2026), services/v1/eleicoes2024.dash.ts e eleicoes2026.dash.ts; backend Eleicoes2024 DashResumoGeral, DashVotosZona,
DashVotosLocalVotacao, DashVotosMunicipio e DashVotosBairro.
Passos: views 2024 no DEV, 3 modulos de leitura, rotas, services, dashFormat, hook, cabecalho do painel, esta Home e o registro.
*/
