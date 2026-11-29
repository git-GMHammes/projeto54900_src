/**
 * =========================================================================
 * FILE HEADER — constants/api.ts
 * =========================================================================
 *
 * PROPOSITO: constantes da API — fonte da verdade dos nomes de grupo/modulo,
 * versoes suportadas, nomes do endpoint-set REST padrao e defaults de
 * paginacao. Espelha app/Config/Routes.php do backend CodeIgniter; qualquer
 * grupo/rota novo no backend precisa de uma entrada correspondente aqui
 * antes de um service em services/v1/*.ts poder usa-lo.
 *
 * DEPENDENCIAS: config/env (env.apiVersion) e types/api (PageParams).
 * CONSUMIDORES: todos os services/v1/*.ts (API_GROUPS, DEFAULT_API_VERSION),
 * services/resourceFactory.ts (RESOURCE_ENDPOINTS, monta os metodos REST),
 * utils/querystring.ts e hooks/usePagination.ts (PAGINATION_DEFAULTS).
 *
 * COMO REAPROVEITAR AO ADICIONAR UM GRUPO NOVO NO BACKEND: acrescentar a
 * chave em API_GROUPS com o mesmo prefixo de path do backend, depois criar
 * o service correspondente em services/v1/<recurso>.table.ts (ou .view.ts)
 * chamando createResource(API_GROUPS.<recurso>, 'v1').
 * -------------------------------------------------------------------------
 */

import { env } from '@/config/env';
import type { PageParams } from '@/types/api';

/** Versoes de API suportadas pelo frontend. Cada uma tem sua pasta em routes/ e services/. */
export const API_VERSIONS = ['v1', 'v1a'] as const;
export type ApiVersion = (typeof API_VERSIONS)[number];

/** Versao usada por padrao pelos services quando nenhuma e informada explicitamente. */
export const DEFAULT_API_VERSION: string = env.apiVersion;

/** Grupos de rota da API (prefixos de path). O sufixo "-view" consulta a view read-only. */
export const API_GROUPS = {
  auth: 'auth',
  userManager: 'user-manager',
  userManagerView: 'user-manager-view',
  eleicoes2026Votos1t2tRjView: 'eleicoes2026-votos-1t-2t-rj-view',
  eleicoes2026Votos1t2tRjMunicipioView: 'eleicoes2026-votos-1t-2t-rj-municipio-view',
  eleicoes2026Votos1t2tRjBairroView: 'eleicoes2026-votos-1t-2t-rj-bairro-view',
  eleicoes2026DashResumoGeralView: 'eleicoes2026-dash-resumo-geral-view',
  eleicoes2026DashEleitoradoMunicipioView: 'eleicoes2026-dash-eleitorado-municipio-view',
  eleicoes2026DashEleitoradoZonaView: 'eleicoes2026-dash-eleitorado-zona-view',
  eleicoes2026DashEleitoradoBairroView: 'eleicoes2026-dash-eleitorado-bairro-view',
  eleicoes2026DashVotosMunicipioView: 'eleicoes2026-dash-votos-municipio-view',
  eleicoes2026DashVotosZonaView: 'eleicoes2026-dash-votos-zona-view',
  eleicoes2026DashVotosBairroView: 'eleicoes2026-dash-votos-bairro-view',
  eleicoes2026DashVotosLocalVotacaoView: 'eleicoes2026-dash-votos-local-votacao-view',
  eleicoes2026DashVotosPartidoView: 'eleicoes2026-dash-votos-partido-view',
  eleicoes2026DashRankingMunicipioView: 'eleicoes2026-dash-ranking-municipio-view',
  eleicoes2026DashRankingZonaView: 'eleicoes2026-dash-ranking-zona-view',
  eleicoes2026DashRankingBairroView: 'eleicoes2026-dash-ranking-bairro-view',
  eleicoes2024Votos1t2tRjView: 'eleicoes2024-votos-1t-2t-rj-view',
  eleicoes2024Votos1t2tRjMunicipioView: 'eleicoes2024-votos-1t-2t-rj-municipio-view',
  eleicoes2024Votos1t2tRjBairroView: 'eleicoes2024-votos-1t-2t-rj-bairro-view',
  eleicoes2024DashVotosMunicipioView: 'eleicoes2024-dash-votos-municipio-view',
  eleicoes2024DashVotosBairroView: 'eleicoes2024-dash-votos-bairro-view',
  /*
  CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
  Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\constants\api.ts
  BLOCO ADICIONADO - 3 linhas (67 a 69 neste arquivo editado): eleicoes2024DashResumoGeralView, eleicoes2024DashVotosZonaView e eleicoes2024DashVotosLocalVotacaoView
  Antes de :   eleicoes2024DashVotosBairroView: 'eleicoes2024-dash-votos-bairro-view',
  Depois de :   userProfiles: 'user-profiles',
  Motivo: nomear os 3 grupos novos de 2024 que o dashboard da Home salvino-oliveira consulta (resumo, zona, local de votacao).
  */
  eleicoes2024DashResumoGeralView: 'eleicoes2024-dash-resumo-geral-view',
  eleicoes2024DashVotosZonaView: 'eleicoes2024-dash-votos-zona-view',
  eleicoes2024DashVotosLocalVotacaoView: 'eleicoes2024-dash-votos-local-votacao-view',
  userProfiles: 'user-profiles',
  userRoles: 'user-roles',
  uploadManager: 'upload-manager',
  uploadManagerView: 'upload-manager-view',
  formManager: 'form-manager',
  formManagerView: 'form-manager-view',
  formGroups: 'form-groups',
  formRows: 'form-rows',
  formCampos: 'form-campos',
  listManager: 'list-manager',
  listColumns: 'list-columns',
  listActions: 'list-actions',
  tempNav: 'temp-nav',
  tempMenu: 'temp-menu',
  calendarManager: 'calendar-manager',
  calendarManagerView: 'calendar-manager-view',
  calendarEventAttendees: 'calendar-event-attendees',
  calendarEventInvites: 'calendar-event-invites',
  calendarEventReminders: 'calendar-event-reminders',
  calendarEventAttachments: 'calendar-event-attachments',
  timelinePosts: 'timeline-posts',
  timelinePostsView: 'timeline-posts-view',
  timelinePostComments: 'timeline-post-comments',
  timelinePostCommentsView: 'timeline-post-comments-view',
  timelinePostReactions: 'timeline-post-reactions',
  timelinePostRatings: 'timeline-post-ratings',
  timelinePostAttachments: 'timeline-post-attachments',
  chatRoomsManager: 'chat-rooms-manager',
  chatRoomsManagerView: 'chat-rooms-manager-view',
  chatMessages: 'chat-messages',
  chatMessagesView: 'chat-messages-view',
  chatRoomMembers: 'chat-room-members',
  chatRoomMembersView: 'chat-room-members-view',
  chatRoomAttachments: 'chat-room-attachments',
  chatRoomAttachmentsView: 'chat-room-attachments-view',
  chatRoomAttachmentReports: 'chat-room-attachment-reports',
  chatRoomWarnings: 'chat-room-warnings',
  chatRoomFavorites: 'chat-room-favorites',
  messagesManager: 'messages-manager',
  messagesManagerView: 'messages-manager-view',
  messagesUsersView: 'messages-users-view',
  messageGroupsManager: 'message-groups-manager',
  messageGroupsManagerView: 'message-groups-manager-view',
  messageGroupMembers: 'message-group-members',
  messageGroupMembersView: 'message-group-members-view',
  messageUsersGroupsView: 'message-users-groups-view',
  messageGroupMembershipsView: 'message-group-memberships-view',
  messageGroupMessages: 'message-group-messages',
  messageGroupMessagesView: 'message-group-messages-view',
  messageAttachments: 'message-attachments',
  messageAttachmentsView: 'message-attachments-view',
  messageContactsView: 'message-contacts-view',
  messageWarnings: 'message-warnings',
  messageWarningsView: 'message-warnings-view',
  messageGroupReads: 'message-group-reads',
  messageGroupReadsView: 'message-group-reads-view',
  messageGroupChatView: 'message-group-chat-view',
  locationManager: 'location-manager',
  locationManagerView: 'location-manager-view',
  locationTypes: 'location-types',
  // Template — cabecalho e rodape do template (api/v1/temp-header, temp-footer)
  tempHeader: 'temp-header',
  tempFooter: 'temp-footer',
  tempManager: 'temp-manager',
  templateRender: 'template-render',
  templatePublic: 'template-public',
  // Product — produto e caracteristicas (api/v1/product-*)
  productManager: 'product-manager',
  productManagerView: 'product-manager-view',
  productAttributes: 'product-attributes',
  productAttributesView: 'product-attributes-view',
  // Movement — movimento de produto e saldo (api/v1/movement-*)
  movementManager: 'movement-manager',
  movementManagerView: 'movement-manager-view',
  movementStockView: 'movement-stock-view',
  // Service — servico, caracteristicas, pedido e resumo (api/v1/service-*)
  serviceManager: 'service-manager',
  serviceManagerView: 'service-manager-view',
  serviceAttributes: 'service-attributes',
  serviceAttributesView: 'service-attributes-view',
  serviceOrder: 'service-order',
  serviceOrderView: 'service-order-view',
  serviceSummaryView: 'service-summary-view',
  // Health — saude: registro profissional, paciente, prontuario, receita, exame, sinais vitais, alergia e identidade (api/v1/health-*)
  healthRegistrations: 'health-registrations',
  healthRegistrationsView: 'health-registrations-view',
  healthPatients: 'health-patients',
  healthPatientsView: 'health-patients-view',
  healthRecords: 'health-records',
  healthRecordsView: 'health-records-view',
  healthPrescriptions: 'health-prescriptions',
  healthPrescriptionsView: 'health-prescriptions-view',
  healthExams: 'health-exams',
  healthExamsView: 'health-exams-view',
  healthVitals: 'health-vitals',
  healthVitalsView: 'health-vitals-view',
  healthAllergies: 'health-allergies',
  healthAllergiesView: 'health-allergies-view',
  healthUserIdentityView: 'health-user-identity-view',
  sgd: 'sgd',
  sgdView: 'sgd-view',
  companyManager: 'company-manager',
  companyManagerView: 'company-manager-view',
  companyMembers: 'company-members',
  companyMembersView: 'company-members-view',
  companyMembershipsView: 'company-memberships-view',
  companyUsersCompaniesView: 'company-users-companies-view',
  userResourceAccess: 'user-resource-access',
  userResourceAccessView: 'user-resource-access-view',
  resourceAccess: 'resource-access',
  // Map — mapas, pontos, trajetos, CEP e vinculo universal (api/v1/map-*)
  mapIcons: 'map-icons',
  mapIconsView: 'map-icons-view',
  mapManager: 'map-manager',
  mapManagerView: 'map-manager-view',
  mapCategories: 'map-categories',
  mapCategoriesView: 'map-categories-view',
  mapPostalCodes: 'map-postal-codes',
  mapPostalCodesView: 'map-postal-codes-view',
  mapAddresses: 'map-addresses',
  mapAddressesView: 'map-addresses-view',
  mapPoints: 'map-points',
  mapPointsView: 'map-points-view',
  mapRoutes: 'map-routes',
  mapRoutesView: 'map-routes-view',
  mapRouteStops: 'map-route-stops',
  mapRouteStopsView: 'map-route-stops-view',
  mapGeocodeCache: 'map-geocode-cache',
  mapGeocodeCacheView: 'map-geocode-cache-view',
  mapLinks: 'map-links',
  mapLinksView: 'map-links-view',
  mapGeo: 'map-geo',
  dbSchema: 'db-schema',
  // Audit — log de auditoria e acesso (api/v1/audit-logs; so admin)
  auditLogs: 'audit-logs',
} as const;
export type ApiGroup = (typeof API_GROUPS)[keyof typeof API_GROUPS];

/** Nomes do endpoint-set REST padrao exposto pelos ResourceTableController / ResourceViewController. */
export const RESOURCE_ENDPOINTS = {
  find: 'find',
  getGrouped: 'get-grouped',
  search: 'search',
  get: 'get',
  getAll: 'get-all',
  getNoPagination: 'get-no-pagination',
  getDeleted: 'get-deleted',
  getWithDeleted: 'get-with-deleted',
  getDeletedAll: 'get-deleted-all',
  getAllWithDeleted: 'get-all-with-deleted',
  create: 'create',
  update: 'update',
  deleteSoft: 'delete-soft',
  deleteRestore: 'delete-restore',
  deleteHard: 'delete-hard',
  clearDeleted: 'clear-deleted',
} as const;

/** Defaults de paginacao aceitos pela API (?page=&limit=&sort=&order=). */
export const PAGINATION_DEFAULTS: Readonly<PageParams> = Object.freeze({
  page: 1,
  limit: 20,
  sort: 'id',
  order: 'ASC',
});
