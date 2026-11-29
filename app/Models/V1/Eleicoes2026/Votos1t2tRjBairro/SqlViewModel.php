<?php

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\Votos1t2tRjBairro\SqlViewModel.php
LINHA ALTERADA - linha 11 neste arquivo editado:
Era : namespace App\Models\V1\Eleicoes2026\Candidato22001Bairro;
Ficou : namespace App\Models\V1\Eleicoes2026\Votos1t2tRjBairro;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
namespace App\Models\V1\Eleicoes2026\Votos1t2tRjBairro;

use App\Models\V1\BaseViewModel;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\Votos1t2tRjBairro\SqlViewModel.php
LINHA ALTERADA - linha 24 neste arquivo editado:
Era :  * Model da view view_eleicoes_2026_22001_22_bairro — votos do candidato 22001 agregados (soma de qt_votos por cargo).
Ficou :  * Model da view view_eleicoes_2026_votos_1t_2t_rj_bairro — votos de cada candidato agregados (soma de qt_votos por cargo).
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Model da view view_eleicoes_2026_votos_1t_2t_rj_bairro — votos de cada candidato agregados (soma de qt_votos por cargo).
 *
 * Sem coluna id e sem chave unica. Sem company_id: catalogo global, acesso restrito a admin.
 */
class SqlViewModel extends BaseViewModel
{
    protected $DBGroup    = DB_GROUP_001;
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\Votos1t2tRjBairro\SqlViewModel.php
LINHA ALTERADA - linha 39 neste arquivo editado:
Era :     protected $table      = 'view_eleicoes_2026_22001_22_bairro';
Ficou :     protected $table      = 'view_eleicoes_2026_votos_1t_2t_rj_bairro';
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
    protected $table      = 'view_eleicoes_2026_votos_1t_2t_rj_bairro';
    protected $primaryKey = 'cd_municipio';

    protected array $likeFields = [
        'cd_municipio',
        'nm_municipio',
        'ds_cargo',
        'nm_bairro',
    ];

    protected array $sortableFields = [
        'cd_municipio',
        'nm_municipio',
        'nm_bairro',
        'ds_cargo',
        'nr_votavel',
        'qt_votos',
        'qt_secoes',
    ];

    public array $searchFields = [
        'cd_municipio',
        'nm_municipio',
        'nm_bairro',
    ];

    public array $filterFields = [
        'cd_municipio',
        'nm_municipio',
        'nm_bairro',
        'ds_cargo',
        'nr_votavel',
        'qt_votos',
        'qt_secoes',
    ];
}
