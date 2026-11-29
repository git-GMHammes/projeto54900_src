<?php

namespace App\Controllers\Api\V1\Eleicoes2026\DashVotosLocalVotacao;

use App\Controllers\Api\V1\BaseResourceViewController;
use App\Services\V1\Eleicoes2026\DashVotosLocalVotacao\Processor;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Controllers\Api\V1\Eleicoes2026\DashVotosLocalVotacao\ResourceViewController.php
LINHA ALTERADA - linha 20 neste arquivo editado:
Era :  * Controller de recurso somente leitura sobre a view view_dash_votos_local_votacao — Votos do candidato 22001 e eleitorado por local de votacao e cargo.
Ficou :  * Controller de recurso somente leitura sobre a view view_dash_votos_local_votacao — Votos de cada candidato e eleitorado por local de votacao e cargo.
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Controller de recurso somente leitura sobre a view view_dash_votos_local_votacao — Votos de cada candidato e eleitorado por local de votacao e cargo.
 */
class ResourceViewController extends BaseResourceViewController
{
    public function initController(
        RequestInterface $request,
        ResponseInterface $response,
        LoggerInterface $logger
    ): void {
        parent::initController($request, $response, $logger);
        $this->processor = new Processor();
    }
}
