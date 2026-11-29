<?php

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController.php
LINHA ALTERADA - linha 11 neste arquivo editado:
Era : namespace App\Controllers\Api\V1\Eleicoes2026\Candidato22001;
Ficou : namespace App\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
namespace App\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj;

use App\Controllers\Api\V1\BaseResourceTableController;
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController.php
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
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Controllers\Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController.php
LINHA ALTERADA - linha 36 neste arquivo editado:
Era :  * Controller de recurso para a tabela eleicoes_2026_votos_1t_2t_RJ — votos do candidato 22001, 1o e 2o turno 2026 (RJ), por secao.
Ficou :  * Controller de recurso para a tabela eleicoes_2026_votos_1t_2t_RJ — votos de cada candidato, 1o e 2o turno 2026 (RJ), por secao.
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Controller de recurso para a tabela eleicoes_2026_votos_1t_2t_RJ — votos de cada candidato, 1o e 2o turno 2026 (RJ), por secao.
 *
 * Somente leitura: so as rotas de consulta sao registradas. As regras de escrita ficam vazias
 * porque create/update nao tem rota.
 */
class ResourceTableController extends BaseResourceTableController
{
    public function initController(
        RequestInterface $request,
        ResponseInterface $response,
        LoggerInterface $logger
    ): void {
        parent::initController($request, $response, $logger);
        $this->processor = new Processor();
    }

    protected function getCreateRules(): array
    {
        return [];
    }

    protected function getUpdateRules(): array
    {
        return [];
    }
}
