<?php

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\Votos1t2tRj\Processor.php
LINHA ALTERADA - linha 11 neste arquivo editado:
Era : namespace App\Services\V1\Eleicoes2026\Candidato22001;
Ficou : namespace App\Services\V1\Eleicoes2026\Votos1t2tRj;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
namespace App\Services\V1\Eleicoes2026\Votos1t2tRj;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\Votos1t2tRj\Processor.php
LINHA ALTERADA - linha 21 neste arquivo editado:
Era : use App\Models\V1\Eleicoes2026\Candidato22001\SqlTableModel;
Ficou : use App\Models\V1\Eleicoes2026\Votos1t2tRj\SqlTableModel;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
use App\Models\V1\Eleicoes2026\Votos1t2tRj\SqlTableModel;
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\Votos1t2tRj\Processor.php
LINHA ALTERADA - linha 30 neste arquivo editado:
Era : use App\Models\V1\Eleicoes2026\Candidato22001\SqlViewModel;
Ficou : use App\Models\V1\Eleicoes2026\Votos1t2tRj\SqlViewModel;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
use App\Models\V1\Eleicoes2026\Votos1t2tRj\SqlViewModel;
use App\Services\V1\BaseTableService;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\Votos1t2tRj\Processor.php
LINHA ALTERADA - linha 50 neste arquivo editado:
Era :  * Service do modulo Eleicoes2026/Candidato22001 — votos do candidato 22001 (RJ, 1o e 2o turno 2026).
Ficou :  * Service do modulo Eleicoes2026/Votos1t2tRj — votos de cada candidato (RJ, 1o e 2o turno 2026).
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\Votos1t2tRj\Processor.php
LINHA ALTERADA - linha 52 neste arquivo editado:
Era :  * Somente leitura: tabela eleicoes_2026_votos_1t_2t_RJ e view view_eleicoes_2026_22001_22. As rotas de escrita
Ficou :  * Somente leitura: tabela eleicoes_2026_votos_1t_2t_RJ e view view_eleicoes_2026_votos_1t_2t_rj. As rotas de escrita
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Service do modulo Eleicoes2026/Votos1t2tRj — votos de cada candidato (RJ, 1o e 2o turno 2026).
 *
 * Somente leitura: tabela eleicoes_2026_votos_1t_2t_RJ e view view_eleicoes_2026_votos_1t_2t_rj. As rotas de escrita
 * nao sao registradas (ver EndpointTable.php). A leitura generica vem de BaseTableService.
 */
class Processor extends BaseTableService
{
    protected SqlTableModel $tableModel;
    protected SqlViewModel $viewModel;

    public function __construct()
    {
        $this->tableModel = new SqlTableModel();
        $this->viewModel  = new SqlViewModel();
    }
}
