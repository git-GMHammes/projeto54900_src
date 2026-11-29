<?php

namespace App\Services\V1\Eleicoes2026\DashVotosLocalVotacao;

use App\Models\V1\Eleicoes2026\DashVotosLocalVotacao\SqlViewModel;
use App\Services\V1\BaseViewService;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\DashVotosLocalVotacao\Processor.php
LINHA ALTERADA - linha 17 neste arquivo editado:
Era :  * Service do modulo Eleicoes2026/DashVotosLocalVotacao — Votos do candidato 22001 e eleitorado por local de votacao e cargo.
Ficou :  * Service do modulo Eleicoes2026/DashVotosLocalVotacao — Votos de cada candidato e eleitorado por local de votacao e cargo.
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Service do modulo Eleicoes2026/DashVotosLocalVotacao — Votos de cada candidato e eleitorado por local de votacao e cargo.
 *
 * Somente leitura sobre a view view_dash_votos_local_votacao; a leitura generica vem de BaseViewService.
 */
class Processor extends BaseViewService
{
    protected SqlViewModel $viewModel;

    public function __construct()
    {
        $this->viewModel = new SqlViewModel();
    }
}
