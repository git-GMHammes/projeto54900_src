<?php

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\Votos1t2tRjMunicipio\Processor.php
LINHA ALTERADA - linha 11 neste arquivo editado:
Era : namespace App\Services\V1\Eleicoes2026\Candidato22001Municipio;
Ficou : namespace App\Services\V1\Eleicoes2026\Votos1t2tRjMunicipio;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
namespace App\Services\V1\Eleicoes2026\Votos1t2tRjMunicipio;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\Votos1t2tRjMunicipio\Processor.php
LINHA ALTERADA - linha 21 neste arquivo editado:
Era : use App\Models\V1\Eleicoes2026\Candidato22001Municipio\SqlViewModel;
Ficou : use App\Models\V1\Eleicoes2026\Votos1t2tRjMunicipio\SqlViewModel;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
use App\Models\V1\Eleicoes2026\Votos1t2tRjMunicipio\SqlViewModel;
use App\Services\V1\BaseViewService;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\Votos1t2tRjMunicipio\Processor.php
LINHA ALTERADA - linha 41 neste arquivo editado:
Era :  * Service do modulo Eleicoes2026/Candidato22001Municipio — votos do candidato 22001 somados por municipio e cargo.
Ficou :  * Service do modulo Eleicoes2026/Votos1t2tRjMunicipio — votos de cada candidato somados por municipio e cargo.
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Services\V1\Eleicoes2026\Votos1t2tRjMunicipio\Processor.php
LINHA ALTERADA - linha 43 neste arquivo editado:
Era :  * Somente leitura sobre a view view_eleicoes_2026_22001_22_municipio; a leitura generica vem de BaseViewService.
Ficou :  * Somente leitura sobre a view view_eleicoes_2026_votos_1t_2t_rj_municipio; a leitura generica vem de BaseViewService.
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Service do modulo Eleicoes2026/Votos1t2tRjMunicipio — votos de cada candidato somados por municipio e cargo.
 *
 * Somente leitura sobre a view view_eleicoes_2026_votos_1t_2t_rj_municipio; a leitura generica vem de BaseViewService.
 */
class Processor extends BaseViewService
{
    protected SqlViewModel $viewModel;

    public function __construct()
    {
        $this->viewModel = new SqlViewModel();
    }
}
