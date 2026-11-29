<?php

namespace App\Database\Migrations;

use CodeIgniter\Database\Migration;

/**
 * Popula TODAS as tabelas com o estado de dados do ciclo 202611291750.
 *
 * O seed foi DIVIDIDO por tabela (limite de 100 MB por arquivo): em vez de um unico
 * 202611291751_seed_table.sql, le todos os .sql de
 * 202611291751_seed_table/codeigniter54900_db/ (um por tabela, DELETE + INSERT, uma tupla
 * por linha), em ordem alfabetica. Cada arquivo desliga FOREIGN_KEY_CHECKS no proprio
 * cabecalho, entao a ordem entre tabelas nao importa.
 *
 * Depende do ReplaceTable202611291750. DESTRUTIVO: o DELETE FROM de cada tabela apaga
 * dado criado depois do snapshot. Tirar backup do banco antes de aplicar.
 * Sem arquivo (ficam vazias): bu_votos_1t_RJ_2026, bu_votos_2t_RJ_2024, bu_votos_2t_RJ_2026.
 * down() vazio de proposito.
 */
class SeedTable202611291750 extends Migration
{
    public function up()
    {
        $files = glob(__DIR__ . '/202611291751_seed_table/codeigniter54900_db/*.sql');
        if ($files === false || $files === []) {
            throw new \RuntimeException('Seed dividido nao encontrado em 202611291751_seed_table/codeigniter54900_db/');
        }
        sort($files, SORT_STRING);

        foreach ($files as $file) {
            $this->executeSqlFile($file);
        }
    }

    public function down()
    {
        // Sem reversao generica para um dump de dados completo.
    }

    /**
     * Le um arquivo .sql e executa cada statement separadamente — o driver
     * MySQLi do CI4 nao roda multiplos ';' numa unica chamada de query().
     */
    protected function executeSqlFile(string $path): void
    {
        // Leitura em fluxo: um arquivo do seed chega a 40 MB e carregar tudo de uma vez
        // estoura o memory_limit do PHP.
        $handle = fopen($path, 'rb');
        if ($handle === false) {
            throw new \RuntimeException("Nao foi possivel ler {$path}");
        }

        $buffer = '';

        while (($line = fgets($handle)) !== false) {
            $buffer .= $line;

            if (substr(rtrim($line), -1) === ';') {
                $this->runStatement(substr(rtrim($buffer), 0, -1));
                $buffer = '';
            }
        }

        fclose($handle);
        $this->runStatement($buffer);
    }

    protected function runStatement(string $statement): void
    {
        $statement = trim($statement);
        if ($statement !== '') {
            $this->db->query($statement);
        }
    }
}

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 18:30:00
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129183000_seed_dividido_plano.json
Objetivo: classe de migration do seed do ciclo 202611291750, agora lendo o seed dividido por tabela.
Proposito: nenhum arquivo de seed pode passar de 100 MB; o seed unico virou uma pasta com um .sql por tabela.
Ligacoes: le 202611291751_seed_table/codeigniter54900_db/*.sql (92 arquivos); depende de ReplaceTable202611291750.
Passos: up() lista os .sql, ordena e executa cada um com o executeSqlFile em fluxo; sem spark migrate.
*/
