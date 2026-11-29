<?php

namespace App\Models\V1\Eleicoes2024\Votos1t2tRj;

use App\Models\V1\BaseViewModel;

/**
 * Model da view view_eleicoes_2024_votos_1t_2t_rj — votos de cada candidato por secao, com os dados do local de votacao
 * (join com eleitorado_1_turno_2024_RJ).
 *
 * Sem coluna id e sem chave unica: ha varias linhas por secao (turno, cargo, partido). Por isso nao ha rota
 * get/(:num); a ordenacao padrao deve usar uma coluna da view (ex.: sort=cd_municipio_zona_secao).
 * Sem company_id: catalogo global, acesso restrito a admin.
 */
class SqlViewModel extends BaseViewModel
{
    protected $DBGroup    = DB_GROUP_001;
    protected $table      = 'view_eleicoes_2024_votos_1t_2t_rj';
    protected $primaryKey = 'cd_municipio_zona_secao';

    protected array $likeFields = [
        'cd_municipio_zona_secao',
        'eleitorado_cd_municipio_zona_secao',
        'ds_cargo',
        'sg_partido',
        'nm_municipio',
        'nm_local_votacao',
        'ds_endereco',
        /*
        CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 16:00:00
        Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2024\Votos1t2tRj\SqlViewModel.php
        LINHA ADICIONADA - linha 38 neste arquivo editado: 'nm_bairro',
        Antes de : 'ds_endereco',
        Depois de : ];
        Motivo: a view volta a expor nm_bairro (tabela agora 100% preenchida); lista likeFields.
        Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129160000_view_2024_colunas_local_votacao_plano.json
        */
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
        /*
        CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 16:00:00
        Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2024\Votos1t2tRj\SqlViewModel.php
        BLOCO ADICIONADO - 5 linhas (65 a 69 neste arquivo editado): 'nm_bairro', 'nr_cep', 'nr_telefone_local', 'nr_latitude', 'nr_longitude',
        Antes de : 'ds_endereco',
        Depois de : 'qt_eleitor_secao',
        Motivo: a view volta a expor nm_bairro, nr_cep, nr_telefone_local, nr_latitude, nr_longitude (tabela agora 100% preenchida); lista sortableFields.
        Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129160000_view_2024_colunas_local_votacao_plano.json
        */
        'nm_bairro',
        'nr_cep',
        'nr_telefone_local',
        'nr_latitude',
        'nr_longitude',
        'qt_eleitor_secao',
    ];

    public array $searchFields = [
        'cd_municipio_zona_secao',
        'nm_municipio',
        'nm_local_votacao',
        'ds_endereco',
        /*
        CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 16:00:00
        Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2024\Votos1t2tRj\SqlViewModel.php
        BLOCO ADICIONADO - 2 linhas (87 a 88 neste arquivo editado): 'nm_bairro', 'nr_cep',
        Antes de : 'ds_endereco',
        Depois de : 'sg_partido',
        Motivo: a view volta a expor nm_bairro, nr_cep (tabela agora 100% preenchida); lista searchFields.
        Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129160000_view_2024_colunas_local_votacao_plano.json
        */
        'nm_bairro',
        'nr_cep',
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
        /*
        CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 16:00:00
        Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2024\Votos1t2tRj\SqlViewModel.php
        BLOCO ADICIONADO - 2 linhas (109 a 110 neste arquivo editado): 'nm_bairro', 'nr_cep',
        Antes de : 'nm_municipio',
        Depois de : ];
        Motivo: a view volta a expor nm_bairro, nr_cep (tabela agora 100% preenchida); lista filterFields.
        Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129160000_view_2024_colunas_local_votacao_plano.json
        */
        'nm_bairro',
        'nr_cep',
    ];
}
