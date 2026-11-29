/**
 * =========================================================================
 * FILE HEADER — services/v1/index.ts
 * =========================================================================
 *
 * O QUE FAZ: barrel (arquivo agregador) dos services da v1 — reexporta cada
 * instancia/objeto de service com nome unico, para import unico:
 * `import { userManagerView } from '@/services/v1';` em vez de importar
 * arquivo por arquivo.
 *
 * DEPENDENCIAS: todos os demais arquivos deste diretorio
 * (`*.table.ts`, `*.view.ts`, `auth.service.ts`, `dbSchema.ts`,
 * `uploadManager.upload.ts`) — cada um exportando uma instancia nomeada.
 * CONSUMIDORES: paginas e hooks em toda a v1 (pages/v1/**, hooks/useSiteMenu.ts,
 * context/AuthContext.tsx) importam os services daqui.
 *
 * COMO REGISTRAR UM NOVO SERVICE: criar o arquivo `<recurso>.table.ts` (ou
 * `.view.ts`/`.service.ts` conforme o caso, seguindo os padroes descritos no
 * header de cada arquivo deste diretorio) e adicionar uma linha
 * `export { <nome> } from './<arquivo>';` abaixo, mantendo o agrupamento
 * por modulo (auth, user, upload, form, list, nav, menu, meta).
 * -------------------------------------------------------------------------
 */

export { authService } from './auth.service';
export { userManagerTable } from './userManager.table';
export { userManagerView } from './userManager.view';
export {
  eleicoes2026Votos1t2tRjView,
  eleicoes2026Votos1t2tRjMunicipioView,
  eleicoes2026Votos1t2tRjBairroView,
} from './eleicoes2026.view';
/*
CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:10:00
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\services\v1\index.ts
BLOCO ADICIONADO - 5 linhas (41 a 45 neste arquivo editado): export { eleicoes2024Votos1t2tRjView, eleicoes2024Votos1t2tRjMunicipioView, eleicoes2024Votos1t2tRjBairroView } from './eleicoes2024.view';
Antes de : } from './eleicoes2026.view';
Depois de : export { userProfilesTable, userProfilesMe } from './userProfiles.table';
Motivo: exportar no barrel os services de leitura de 2024 (campanha 2024 do mapa SVG-2026).
*/
export {
  eleicoes2024Votos1t2tRjView,
  eleicoes2024Votos1t2tRjMunicipioView,
  eleicoes2024Votos1t2tRjBairroView,
} from './eleicoes2024.view';
export { userProfilesTable, userProfilesMe } from './userProfiles.table';
export { userRolesTable } from './userRoles.table';
export { uploadManagerTable } from './uploadManager.table';
export { uploadManagerView } from './uploadManager.view';
export { uploadManagerUpload } from './uploadManager.upload';
export { formManagerTable } from './formManager.table';
export { formManagerView } from './formManager.view';
export { formGroupsTable } from './formGroups.table';
export { formRowsTable } from './formRows.table';
export { formCamposTable } from './formCampos.table';
export { listManagerTable } from './listManager.table';
export { listColumnsTable } from './listColumns.table';
export { listActionsTable } from './listActions.table';
export { tempNavTable } from './tempNav.table';
export { tempMenuTable } from './tempMenu.table';
export { calendarManagerTable } from './calendarManager.table';
export { calendarManagerView } from './calendarManager.view';
export { calendarEventAttendeesTable, respondToEvent } from './calendarEventAttendees.table';
export { calendarEventInvitesTable } from './calendarEventInvites.table';
export { calendarEventRemindersTable } from './calendarEventReminders.table';
export { calendarEventAttachmentsTable } from './calendarEventAttachments.table';
export { timelinePostsTable, getHomeFeed, getFeedPost } from './timelinePosts.table';
export { timelinePostCommentsTable } from './timelinePostComments.table';
export { timelinePostCommentsView } from './timelinePostComments.view';
export { timelinePostReactionsTable } from './timelinePostReactions.table';
export { timelinePostRatingsTable } from './timelinePostRatings.table';
export { timelinePostAttachmentsTable } from './timelinePostAttachments.table';
export { timelinePostAttachmentsUpload } from './timelinePostAttachments.upload';
export { chatRoomsManagerTable } from './chatRoomsManager.table';
export { chatRoomsManagerView } from './chatRoomsManager.view';
export { chatMessagesTable } from './chatMessages.table';
export { chatMessagesView } from './chatMessages.view';
export { chatRoomMembersTable } from './chatRoomMembers.table';
export { chatRoomMembersView } from './chatRoomMembers.view';
export { chatRoomAttachmentsTable } from './chatRoomAttachments.table';
export { chatRoomAttachmentsView } from './chatRoomAttachments.view';
export { chatRoomAttachmentReportsTable } from './chatRoomAttachmentReports.table';
export { chatRoomWarningsTable } from './chatRoomWarnings.table';
export { chatRoomFavoritesTable } from './chatRoomFavorites.table';
export { chatRoomAttachmentsUpload } from './chatRoomAttachments.upload';
export { messagesManagerTable } from './messagesManager.table';
export { messagesManagerView } from './messagesManager.view';
export { messagesUsersView } from './messagesUsers.view';
export { messageGroupsManagerTable } from './messageGroupsManager.table';
export { messageGroupsManagerView } from './messageGroupsManager.view';
export { messageGroupMembersTable, syncMessageGroupMembers } from './messageGroupMembers.table';
export type { MessageGroupSyncResult } from './messageGroupMembers.table';
export { messageGroupMembersView } from './messageGroupMembers.view';
export { messageUsersGroupsView } from './messageUsersGroups.view';
export { messageGroupMembershipsView } from './messageGroupMemberships.view';
export { messageGroupMessagesTable } from './messageGroupMessages.table';
export { messageGroupMessagesView } from './messageGroupMessages.view';
export { messageAttachmentsTable } from './messageAttachments.table';
export { messageAttachmentsView } from './messageAttachments.view';
export { messageAttachmentsUpload } from './messageAttachments.upload';
export { messageContactsView } from './messageContacts.view';
export { messageWarningsTable } from './messageWarnings.table';
export { messageWarningsView } from './messageWarnings.view';
export { messageGroupReadsTable } from './messageGroupReads.table';
export { messageGroupReadsView } from './messageGroupReads.view';
export { messageGroupChatView } from './messageGroupChat.view';
export type { MessageAttachmentUploadArgs } from './messageAttachments.upload';
export { dbSchema } from './dbSchema';
export { locationManagerTable } from './locationManager.table';
export { locationManagerView } from './locationManager.view';
export { locationTypesTable } from './locationTypes.table';
export { tempHeaderTable } from './tempHeader.table';
export { tempFooterTable } from './tempFooter.table';
export { tempManagerTable } from './tempManager.table';
export { templateRenderGet, templateRenderSetPreference, templatePublicGet } from './templateRender';
export { productManagerTable } from './productManager.table';
export { productAttributesTable } from './productAttributes.table';
export { movementManagerTable } from './movementManager.table';
export { serviceManagerTable } from './serviceManager.table';
export { serviceAttributesTable } from './serviceAttributes.table';
export { serviceOrderTable } from './serviceOrder.table';
export { productManagerView } from './productManager.view';
export { productAttributesView } from './productAttributes.view';
export { movementManagerView } from './movementManager.view';
export { movementStockView } from './movementStock.view';
export { serviceManagerView } from './serviceManager.view';
export { serviceAttributesView } from './serviceAttributes.view';
export { serviceOrderView } from './serviceOrder.view';
export { serviceSummaryView } from './serviceSummary.view';
// Health — saude: 7 tabelas (escrita) e 8 views (leitura)
export { healthRegistrationsTable } from './healthRegistrations.table';
export { healthPatientsTable } from './healthPatients.table';
export { healthRecordsTable } from './healthRecords.table';
export { healthPrescriptionsTable } from './healthPrescriptions.table';
export { healthExamsTable } from './healthExams.table';
export { healthVitalsTable } from './healthVitals.table';
export { healthAllergiesTable } from './healthAllergies.table';
export { healthRegistrationsView } from './healthRegistrations.view';
export { healthPatientsView } from './healthPatients.view';
export { healthRecordsView } from './healthRecords.view';
export { healthPrescriptionsView } from './healthPrescriptions.view';
export { healthExamsView } from './healthExams.view';
export { healthVitalsView } from './healthVitals.view';
export { healthAllergiesView } from './healthAllergies.view';
export { healthUserIdentityView } from './healthUserIdentity.view';
export { sgdTable } from './sgd.table';
export { sgdView } from './sgd.view';
export { companyManagerTable } from './companyManager.table';
export { companyManagerView } from './companyManager.view';
export { companyMembersTable, syncCompanyMembers } from './companyMembers.table';
export type { CompanySyncResult } from './companyMembers.table';
export { companyMembersView } from './companyMembers.view';
export { companyMembershipsView } from './companyMemberships.view';
export { companyUsersCompaniesView } from './companyUsersCompanies.view';
export { userResourceAccessTable } from './userResourceAccess.table';
export { userResourceAccessView } from './userResourceAccess.view';
export { checkResourceAccess, isDenied } from './resourceAccess';
export type { ResourceAccessResult, ResourceType } from './resourceAccess';
// Map
export { mapIconsTable } from './mapIcons.table';
export { mapIconsView } from './mapIcons.view';
export { mapManagerTable } from './mapManager.table';
export { mapManagerView } from './mapManager.view';
export { mapCategoriesTable } from './mapCategories.table';
export { mapCategoriesView } from './mapCategories.view';
export { mapPostalCodesTable } from './mapPostalCodes.table';
export { mapPostalCodesView } from './mapPostalCodes.view';
export { mapAddressesTable } from './mapAddresses.table';
export { mapAddressesView } from './mapAddresses.view';
export { mapPointsTable } from './mapPoints.table';
export { mapPointsView } from './mapPoints.view';
export { mapRoutesTable } from './mapRoutes.table';
export { mapRoutesView } from './mapRoutes.view';
export { mapRouteStopsTable } from './mapRouteStops.table';
export { mapRouteStopsView } from './mapRouteStops.view';
export { mapGeocodeCacheTable } from './mapGeocodeCache.table';
export { mapGeocodeCacheView } from './mapGeocodeCache.view';
export { mapLinksTable } from './mapLinks.table';
export { mapLinksView } from './mapLinks.view';
export { mapGeo } from './mapGeo';
