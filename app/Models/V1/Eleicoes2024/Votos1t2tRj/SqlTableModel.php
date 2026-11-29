<?php

namespace App\Models\V1\Eleicoes2024\Votos1t2tRj;

use App\Models\V1\BaseTableModel;

/**
 * Model da tabela eleicoes_2024_votos_1t_2t_RJ — votos de cada candidato, 1o turno 2024 (RJ), por secao.
 *
 * Somente leitura: dados importados (eleicoes 2024). Nenhuma coluna e gravavel pela API.
 * Sem company_id: catalogo global, acesso restrito a admin (Config/Filters.php).
 */
class SqlTableModel extends BaseTableModel
{
    protected $DBGroup        = DB_GROUP_001;
    protected $table          = 'eleicoes_2024_votos_1t_2t_RJ';
    protected $primaryKey     = 'id';
    protected $useSoftDeletes = false;
    protected $useTimestamps  = false;

    protected $hidden = [];

    /** Somente leitura: nada e inserido ou atualizado pela API. */
    protected $allowedFields = [];

    protected array $likeFields = [
        'sg_uf',
        'cd_municipio',
        'nr_zona',
        'nr_secao',
        'cd_municipio_zona_secao',
        'ds_cargo',
        'tp_voto',
        'sg_partido',
        'nm_votavel',
    ];

    protected array $sortableFields = [
        'id',
        'sg_uf',
        'nr_turno',
        'cd_municipio',
        'nr_zona',
        'nr_secao',
        'cd_municipio_zona_secao',
        'ds_cargo',
        'tp_voto',
        'nr_partido',
        'sg_partido',
        'nr_votavel',
        'nm_votavel',
        'qt_votos',
    ];

    public array $searchFields = [
        'cd_municipio_zona_secao',
        'nm_votavel',
        'sg_partido',
        'ds_cargo',
    ];
}

/*
CODE/NEW - Gustavo Hammes - 28-11-2026 - 21:37:50
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261128213750_eleicoes_2024_votos_1t_2t_rj_plano.json
Objetivo: model da tabela eleicoes_2024_votos_1t_2t_RJ (somente leitura)
Proposito: expor em leitura a tabela eleicoes_2024_votos_1t_2t_RJ (votos 2024 do RJ, 1o turno, por secao), espelhando o modulo Eleicoes2026/Votos1t2tRj.
Ligacoes: Config/Routes.php (grupo eleicoes2024-votos-1t-2t-rj), Config/Filters.php (eleicoesauth), tabela eleicoes_2024_votos_1t_2t_RJ (carga: Redmine/SCRIPTS/Sql/20261128213750_criar_carregar_eleicoes_2024_votos_1t_2t_rj.sql).
Passos: criar tabela e carregar SALVINO OLIVEIRA; criar rotas, controller, service e model; registrar rotas e filtro; documentar.
*/
