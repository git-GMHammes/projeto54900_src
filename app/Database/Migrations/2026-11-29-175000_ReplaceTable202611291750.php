<?php

namespace App\Database\Migrations;

use CodeIgniter\Database\Migration;

/**
 * Recria TODO o schema do banco a partir do dump SQL puro do ciclo 202611291750
 * (202611291750_replace_table.sql - DROP TABLE IF EXISTS + CREATE TABLE IF NOT EXISTS
 * das 95 tabelas base do banco DEV).
 *
 * Ordem de execucao pelo timestamp: replace_table (1750) -> seed_table (1751) ->
 * replace_view (1752). down() vazio de proposito: nao ha inverso generico.
 */
class ReplaceTable202611291750 extends Migration
{
    public function up()
    {
        $this->executeSqlFile(__DIR__ . '/202611291750_replace_table.sql');
    }

    public function down()
    {
        // Sem reversao generica para um dump de schema completo.
    }

    /**
     * Le um arquivo .sql e executa cada statement separadamente — o driver
     * MySQLi do CI4 nao roda multiplos ';' numa unica chamada de query().
     * Entende `DELIMITER` (usado nos CREATE TRIGGER): a linha DELIMITER nao
     * vai ao banco, so troca o terminador do parser. Pula CREATE DATABASE /
     * USE (banco vem da configuracao da conexao).
     */
    protected function executeSqlFile(string $path): void
    {
        $lines = file($path, FILE_IGNORE_NEW_LINES);
        if ($lines === false) {
            throw new \RuntimeException("Nao foi possivel ler {$path}");
        }

        $delimiter = ';';
        $buffer    = '';

        foreach ($lines as $line) {
            if ($buffer === '' && preg_match('/^\s*DELIMITER\s+(\S+)\s*$/i', $line, $m)) {
                $delimiter = $m[1];
                continue;
            }

            $buffer .= $line . "\n";
            $trimmed = rtrim($buffer);

            if (substr($trimmed, -strlen($delimiter)) === $delimiter) {
                $this->runStatement(substr($trimmed, 0, -strlen($delimiter)));
                $buffer = '';
            }
        }

        $this->runStatement($buffer);
    }

    protected function runStatement(string $statement): void
    {
        $statement = trim($statement);
        if ($statement === '' || preg_match('/^(CREATE\s+DATABASE|USE\s)/i', $statement)) {
            return;
        }
        $this->db->query($statement);
    }
}

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 18:03:01
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129180301_migrate_views_build_plano.json
Objetivo: classe de migration do ciclo REMAKE 202611291750 (2026-11-29-175000_ReplaceTable202611291750.php).
Proposito: fechar o ciclo com as 3 classes PHP (replace_table, seed_table, replace_view), uma por .sql.
Ligacoes: le 202611291750_replace_table.sql ao lado, na mesma pasta; as tres rodam em ordem pelo timestamp do nome do arquivo.
Passos: copia do padrao do ciclo 202611221920 com nomes e timestamps novos; sem spark migrate.
*/
