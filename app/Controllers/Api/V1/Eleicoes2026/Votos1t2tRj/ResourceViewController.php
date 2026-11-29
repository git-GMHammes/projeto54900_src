<?php

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj\ResourceViewController.php
LINHA ALTERADA - linha 11 neste arquivo editado:
Era : namespace App\Controllers\Api\V1\Eleicoes2026\Candidato22001;
Ficou : namespace App\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
namespace App\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj;

use App\Controllers\Api\V1\BaseResourceViewController;
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj\ResourceViewController.php
LINHA ALTERADA - linha 22 neste arquivo editado:
Era : use App\Services\V1\Eleicoes2026\Candidato22001\Processor;
Ficou : use App\Services\V1\Eleicoes2026\Votos1t2tRj\Processor;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
use App\Services\V1\Eleicoes2026\Votos1t2tRj\Processor;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj\ResourceViewController.php
LINHA ALTERADA - linha 36 neste arquivo editado:
Era :  * Controller de recurso somente leitura sobre a view view_eleicoes_2026_22001_22 — votos do candidato 22001.
Ficou :  * Controller de recurso somente leitura sobre a view view_eleicoes_2026_votos_1t_2t_rj — votos de cada candidato.
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Controller de recurso somente leitura sobre a view view_eleicoes_2026_votos_1t_2t_rj — votos de cada candidato.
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
