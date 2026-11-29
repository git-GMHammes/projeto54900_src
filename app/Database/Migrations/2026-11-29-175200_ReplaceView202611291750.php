<?php

namespace App\Database\Migrations;

use CodeIgniter\Database\Migration;

/**
 * Recria as 110 views do banco a partir da definicao real de cada uma no banco DEV
 * (202611291752_replace_view.sql - DROP VIEW IF EXISTS + CREATE VIEW de cada uma).
 *
 * Depende do ReplaceTable202611291750 (as views apontam para as tabelas).
 * down() faz DROP VIEW IF EXISTS de cada view.
 */
class ReplaceView202611291750 extends Migration
{
    public function up()
    {
        $this->executeSqlFile(__DIR__ . '/202611291752_replace_view.sql');
    }

    public function down()
    {
        $this->db->query('DROP VIEW IF EXISTS `view_user_resource_access`');
        $this->db->query('DROP VIEW IF EXISTS `view_user_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_user_directory`');
        $this->db->query('DROP VIEW IF EXISTS `view_upload_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_timeline_posts`');
        $this->db->query('DROP VIEW IF EXISTS `view_timeline_post_reports`');
        $this->db->query('DROP VIEW IF EXISTS `view_timeline_post_reactions`');
        $this->db->query('DROP VIEW IF EXISTS `view_timeline_post_ratings`');
        $this->db->query('DROP VIEW IF EXISTS `view_timeline_post_comments`');
        $this->db->query('DROP VIEW IF EXISTS `view_timeline_post_attachments`');
        $this->db->query('DROP VIEW IF EXISTS `view_timeline_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_temp_nav`');
        $this->db->query('DROP VIEW IF EXISTS `view_temp_menu`');
        $this->db->query('DROP VIEW IF EXISTS `view_temp_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_temp_header`');
        $this->db->query('DROP VIEW IF EXISTS `view_temp_footer`');
        $this->db->query('DROP VIEW IF EXISTS `view_sgd_document_types`');
        $this->db->query('DROP VIEW IF EXISTS `view_service_summary`');
        $this->db->query('DROP VIEW IF EXISTS `view_service_order`');
        $this->db->query('DROP VIEW IF EXISTS `view_service_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_service_attributes`');
        $this->db->query('DROP VIEW IF EXISTS `view_route_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_product_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_product_attributes`');
        $this->db->query('DROP VIEW IF EXISTS `view_nav_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_movement_stock`');
        $this->db->query('DROP VIEW IF EXISTS `view_movement_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_messages_users`');
        $this->db->query('DROP VIEW IF EXISTS `view_messages_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_warnings`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_users_groups`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_mentions`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_groups_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_group_reads`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_group_posts`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_group_messages`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_group_memberships`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_group_members`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_group_chat_summary`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_contacts`');
        $this->db->query('DROP VIEW IF EXISTS `view_message_attachments`');
        $this->db->query('DROP VIEW IF EXISTS `view_menu_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_routes`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_route_stops`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_postal_codes`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_points`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_links`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_icons`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_geocode_cache`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_categories`');
        $this->db->query('DROP VIEW IF EXISTS `view_map_addresses`');
        $this->db->query('DROP VIEW IF EXISTS `view_location_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_list_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_list_columns`');
        $this->db->query('DROP VIEW IF EXISTS `view_list_actions`');
        $this->db->query('DROP VIEW IF EXISTS `view_health_vitals`');
        $this->db->query('DROP VIEW IF EXISTS `view_health_user_identity`');
        $this->db->query('DROP VIEW IF EXISTS `view_health_registrations`');
        $this->db->query('DROP VIEW IF EXISTS `view_health_records`');
        $this->db->query('DROP VIEW IF EXISTS `view_health_prescriptions`');
        $this->db->query('DROP VIEW IF EXISTS `view_health_patients`');
        $this->db->query('DROP VIEW IF EXISTS `view_health_exams`');
        $this->db->query('DROP VIEW IF EXISTS `view_health_allergies`');
        $this->db->query('DROP VIEW IF EXISTS `view_form_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_eleicoes_2026_votos_1t_2t_rj_municipio`');
        $this->db->query('DROP VIEW IF EXISTS `view_eleicoes_2026_votos_1t_2t_rj_bairro`');
        $this->db->query('DROP VIEW IF EXISTS `view_eleicoes_2026_votos_1t_2t_rj`');
        $this->db->query('DROP VIEW IF EXISTS `view_eleicoes_2026_1_turno_bairro`');
        $this->db->query('DROP VIEW IF EXISTS `view_eleicoes_2024_votos_1t_2t_rj_municipio`');
        $this->db->query('DROP VIEW IF EXISTS `view_eleicoes_2024_votos_1t_2t_rj_bairro`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_votos_partido`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_votos_local_votacao`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_resumo_geral`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_ranking_zona`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_votos_zona`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_ranking_municipio`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_votos_municipio`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_ranking_bairro`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_votos_bairro`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_eleitorado_zona`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_eleitorado_municipio`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_eleitorado_bairro`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_2024_votos_zona`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_2024_votos_municipio`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_2024_votos_local_votacao`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_2024_votos_bairro`');
        $this->db->query('DROP VIEW IF EXISTS `view_dash_2024_resumo_geral`');
        $this->db->query('DROP VIEW IF EXISTS `view_eleicoes_2024_votos_1t_2t_rj`');
        $this->db->query('DROP VIEW IF EXISTS `view_company_users_companies`');
        $this->db->query('DROP VIEW IF EXISTS `view_company_memberships`');
        $this->db->query('DROP VIEW IF EXISTS `view_company_members`');
        $this->db->query('DROP VIEW IF EXISTS `view_company_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_chat_rooms_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_chat_room_warnings`');
        $this->db->query('DROP VIEW IF EXISTS `view_chat_room_members`');
        $this->db->query('DROP VIEW IF EXISTS `view_chat_room_favorites`');
        $this->db->query('DROP VIEW IF EXISTS `view_chat_room_attachments`');
        $this->db->query('DROP VIEW IF EXISTS `view_chat_room_attachment_reports`');
        $this->db->query('DROP VIEW IF EXISTS `view_chat_messages`');
        $this->db->query('DROP VIEW IF EXISTS `view_chat_message_mentions`');
        $this->db->query('DROP VIEW IF EXISTS `view_chat_message_edits`');
        $this->db->query('DROP VIEW IF EXISTS `view_calendar_manager`');
        $this->db->query('DROP VIEW IF EXISTS `view_calendar_event_reminders`');
        $this->db->query('DROP VIEW IF EXISTS `view_calendar_event_invites`');
        $this->db->query('DROP VIEW IF EXISTS `view_calendar_event_extended_properties`');
        $this->db->query('DROP VIEW IF EXISTS `view_calendar_event_attendees`');
        $this->db->query('DROP VIEW IF EXISTS `view_calendar_event_attachments`');
        $this->db->query('DROP VIEW IF EXISTS `view_bootstrap_icons`');
        $this->db->query('DROP VIEW IF EXISTS `view_aux_cor`');
    }

    /**
     * Le um arquivo .sql e executa cada statement separadamente — o driver
     * MySQLi do CI4 nao roda multiplos ';' numa unica chamada de query().
     */
    protected function executeSqlFile(string $path): void
    {
        $sql = file_get_contents($path);
        if ($sql === false) {
            throw new \RuntimeException("Nao foi possivel ler {$path}");
        }

        $statements = preg_split('/;\s*[\r\n]+/', $sql);

        foreach ($statements as $statement) {
            $statement = trim($statement);
            if ($statement === '') {
                continue;
            }
            $this->db->query($statement);
        }
    }
}

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 18:03:01
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129180301_migrate_views_build_plano.json
Objetivo: classe de migration do ciclo REMAKE 202611291750 (2026-11-29-175200_ReplaceView202611291750.php).
Proposito: fechar o ciclo com as 3 classes PHP (replace_table, seed_table, replace_view), uma por .sql.
Ligacoes: le 202611291752_replace_view.sql ao lado, na mesma pasta; as tres rodam em ordem pelo timestamp do nome do arquivo.
Passos: copia do padrao do ciclo 202611221920 com nomes e timestamps novos; sem spark migrate.
*/
