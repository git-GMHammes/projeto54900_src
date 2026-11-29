<?php

namespace App\Models\V1\Eleicoes2026\DashRankingBairro;

use App\Models\V1\BaseViewModel;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\DashRankingBairro\SqlViewModel.php
LINHA ALTERADA - linha 16 neste arquivo editado:
Era :  * Model da view view_dash_ranking_bairro — Ranking de bairros por votos do candidato 22001 e por cargo.
Ficou :  * Model da view view_dash_ranking_bairro — Ranking de bairros por votos de cada candidato e por cargo.
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Model da view view_dash_ranking_bairro — Ranking de bairros por votos de cada candidato e por cargo.
 *
 * Sem coluna id e sem chave unica. Sem company_id: catalogo global, leitura pelo token especial das Eleicoes ou admin.
 */
class SqlViewModel extends BaseViewModel
{
    protected $DBGroup    = DB_GROUP_001;
    protected $table      = 'view_dash_ranking_bairro';
    protected $primaryKey = 'cd_municipio';

    protected array $likeFields = [
        'cd_municipio',
        'nm_municipio',
        'nm_bairro',
        'ds_cargo',
    ];

    protected array $sortableFields = [
        'cd_municipio',
        'nm_municipio',
        'nm_bairro',
        'ds_cargo',
        'nr_votavel',
        'qt_votos',
        'qt_eleitores',
        'pct_votos_eleitorado',
        'nr_ranking_votos',
        'nr_ranking_pct',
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
        'qt_eleitores',
        'pct_votos_eleitorado',
        'nr_ranking_votos',
        'nr_ranking_pct',
    ];
}
