<?php

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\Votos1t2tRj\SqlTableModel.php
LINHA ALTERADA - linha 11 neste arquivo editado:
Era : namespace App\Models\V1\Eleicoes2026\Candidato22001;
Ficou : namespace App\Models\V1\Eleicoes2026\Votos1t2tRj;
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
namespace App\Models\V1\Eleicoes2026\Votos1t2tRj;

use App\Models\V1\BaseTableModel;

/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Models\V1\Eleicoes2026\Votos1t2tRj\SqlTableModel.php
LINHA ALTERADA - linha 24 neste arquivo editado:
Era :  * Model da tabela eleicoes_2026_votos_1t_2t_RJ — votos do candidato 22001, 1o e 2o turno 2026 (RJ), por secao.
Ficou :  * Model da tabela eleicoes_2026_votos_1t_2t_RJ — votos de cada candidato, 1o e 2o turno 2026 (RJ), por secao.
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
/**
 * Model da tabela eleicoes_2026_votos_1t_2t_RJ — votos de cada candidato, 1o e 2o turno 2026 (RJ), por secao.
 *
 * Somente leitura: dados importados (eleicoes 2026). Nenhuma coluna e gravavel pela API.
 * Sem company_id: catalogo global, acesso restrito a admin (Config/Filters.php).
 */
class SqlTableModel extends BaseTableModel
{
    protected $DBGroup        = DB_GROUP_001;
    protected $table          = 'eleicoes_2026_votos_1t_2t_RJ';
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
