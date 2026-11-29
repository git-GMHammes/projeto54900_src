<?php

namespace App\Models\V1\Eleicoes2026\DashVotosPartido;

use App\Models\V1\BaseViewModel;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\DashVotosPartido\SqlViewModel.php
LINHA ALTERADA - linha 16 neste arquivo editado:
Era :  * Model da view view_dash_votos_partido — Votos do candidato 22001 por cargo e partido.
Ficou :  * Model da view view_dash_votos_partido — Votos de cada candidato por cargo e partido.
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Model da view view_dash_votos_partido — Votos de cada candidato por cargo e partido.
 *
 * Sem coluna id e sem chave unica. Sem company_id: catalogo global, leitura pelo token especial das Eleicoes ou admin.
 */
class SqlViewModel extends BaseViewModel
{
    protected $DBGroup    = DB_GROUP_001;
    protected $table      = 'view_dash_votos_partido';
    protected $primaryKey = 'ds_cargo';

    protected array $likeFields = [
        'ds_cargo',
        'sg_partido',
        'nm_votavel',
    ];

    protected array $sortableFields = [
        'ds_cargo',
        'nr_partido',
        'sg_partido',
        'nr_votavel',
        'nm_votavel',
        'qt_votos',
        'qt_municipios',
        'qt_secoes',
        'pct_votos_cargo',
    ];

    public array $searchFields = [
        'sg_partido',
        'nm_votavel',
    ];

    public array $filterFields = [
        'ds_cargo',
        'nr_partido',
        'sg_partido',
        'nr_votavel',
        'nm_votavel',
        'qt_votos',
        'qt_municipios',
        'qt_secoes',
        'pct_votos_cargo',
    ];
}
