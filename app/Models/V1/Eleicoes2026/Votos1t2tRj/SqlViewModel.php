<?php

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\Votos1t2tRj\SqlViewModel.php
LINHA ALTERADA - linha 11 neste arquivo editado:
Era : namespace App\Models\V1\Eleicoes2026\Candidato22001;
Ficou : namespace App\Models\V1\Eleicoes2026\Votos1t2tRj;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
namespace App\Models\V1\Eleicoes2026\Votos1t2tRj;

use App\Models\V1\BaseViewModel;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\Votos1t2tRj\SqlViewModel.php
LINHA ALTERADA - linha 24 neste arquivo editado:
Era :  * Model da view view_eleicoes_2026_22001_22 — votos do candidato 22001 por secao, com os dados do local de votacao
Ficou :  * Model da view view_eleicoes_2026_votos_1t_2t_rj — votos de cada candidato por secao, com os dados do local de votacao
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Model da view view_eleicoes_2026_votos_1t_2t_rj — votos de cada candidato por secao, com os dados do local de votacao
 * (join com eleitorado_1_turno_2026_RJ).
 *
 * Sem coluna id e sem chave unica: ha varias linhas por secao (turno, cargo, partido). Por isso nao ha rota
 * get/(:num); a ordenacao padrao deve usar uma coluna da view (ex.: sort=cd_municipio_zona_secao).
 * Sem company_id: catalogo global, acesso restrito a admin.
 */
class SqlViewModel extends BaseViewModel
{
    protected $DBGroup    = DB_GROUP_001;
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\Votos1t2tRj\SqlViewModel.php
LINHA ALTERADA - linha 42 neste arquivo editado:
Era :     protected $table      = 'view_eleicoes_2026_22001_22';
Ficou :     protected $table      = 'view_eleicoes_2026_votos_1t_2t_rj';
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
    protected $table      = 'view_eleicoes_2026_votos_1t_2t_rj';
    protected $primaryKey = 'cd_municipio_zona_secao';

    protected array $likeFields = [
        'cd_municipio_zona_secao',
        'eleitorado_cd_municipio_zona_secao',
        'ds_cargo',
        'sg_partido',
        'nm_municipio',
        'nm_local_votacao',
        'ds_endereco',
        'nm_bairro',
    ];

    protected array $sortableFields = [
        'cd_municipio',
        'nr_zona',
        'nr_secao',
        'cd_municipio_zona_secao',
        'ds_cargo',
        'nr_votavel',
        'nr_partido',
        'sg_partido',
        'qt_votos',
        'nr_turno',
        'nm_municipio',
        'eleitorado_cd_municipio_zona_secao',
        'nm_local_votacao',
        'ds_endereco',
        'nm_bairro',
        'nr_latitude',
        'nr_longitude',
        'cd_situ_local_votacao',
        'qt_eleitor_secao',
    ];

    public array $searchFields = [
        'cd_municipio_zona_secao',
        'nm_municipio',
        'nm_local_votacao',
        'ds_endereco',
        'nm_bairro',
        'sg_partido',
        'ds_cargo',
    ];

    public array $filterFields = [
        'cd_municipio',
        'nr_turno',
        'ds_cargo',
        'nr_votavel',
        'sg_partido',
        'nm_municipio',
        'nm_bairro',
    ];
}
