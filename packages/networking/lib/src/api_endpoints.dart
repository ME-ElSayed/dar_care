/// Verified `/api/v1` endpoint paths matching `DareCare_API_Endpoints.json`
/// and ASP.NET Core controllers.
abstract final class ApiEndpoints {
  static const String apiPrefix = '/api/v1';

  // Auth & security
  static const String authRegisterPatient = '$apiPrefix/auth/register/patient';
  static const String authRegisterNurse = '$apiPrefix/auth/register/nurse';
  static const String authLogin = '$apiPrefix/auth/login';
  static const String authGoogleConfig = '$apiPrefix/auth/google/config';
  static const String authGoogle = '$apiPrefix/auth/google';
  static const String authGoogleLink = '$apiPrefix/auth/google/link';
  static const String authGoogleUnlink = '$apiPrefix/auth/google/unlink';
  static const String authApple = '$apiPrefix/auth/apple';
  static const String authAppleLink = '$apiPrefix/auth/apple/link';
  static const String authAppleUnlink = '$apiPrefix/auth/apple/unlink';
  static const String authSignInMethods = '$apiPrefix/auth/sign-in-methods';
  static const String authAuthenticatorSetup =
      '$apiPrefix/auth/authenticator/setup';
  static const String authAuthenticatorEnable =
      '$apiPrefix/auth/authenticator/enable';
  static const String authAuthenticatorDisable =
      '$apiPrefix/auth/authenticator/disable';
  static const String authAuthenticatorLogin =
      '$apiPrefix/auth/authenticator/login';
  static const String authRefresh = '$apiPrefix/auth/refresh';
  static const String authLogout = '$apiPrefix/auth/logout';
  static const String authLogoutAll = '$apiPrefix/auth/logout-all';
  static const String authChangePassword = '$apiPrefix/auth/change-password';
  static const String authDeleteAccount = '$apiPrefix/auth/delete-account';
  static const String authMe = '$apiPrefix/auth/me';
  static const String authResendVerification =
      '$apiPrefix/auth/resend-verification';
  static const String authVerifyEmail = '$apiPrefix/auth/verify-email';
  static const String authForgotPassword = '$apiPrefix/auth/forgot-password';
  static const String authResetPassword = '$apiPrefix/auth/reset-password';
  static const String authEmailChangeRequest =
      '$apiPrefix/auth/email-change/request';
  static const String authEmailChangeConfirm =
      '$apiPrefix/auth/email-change/confirm';

  // Dashboard & patient account
  static const String dashboardMe = '$apiPrefix/dashboard/me';
  static const String patientMe = '$apiPrefix/patients/me';
  static const String patientAddresses = '$apiPrefix/patients/me/addresses';
  static String patientAddress(String addressId) =>
      '$patientAddresses/$addressId';
  static String patientAddressDefault(String addressId) =>
      '$patientAddresses/$addressId/default';
  static const String patientFamilyMembers =
      '$apiPrefix/patients/me/family-members';
  static String patientFamilyMember(String id) => '$patientFamilyMembers/$id';
  static const String patientNotificationPreferences =
      '$apiPrefix/patients/me/notification-preferences';
  static const String favoriteNurses = '$apiPrefix/favorites/nurses';
  static String favoriteNurse(String nurseId) => '$favoriteNurses/$nurseId';

  // Discovery, matching & care requests
  static const String skills = '$apiPrefix/skills';
  static const String services = '$apiPrefix/services';
  static const String servicesSearch = '$apiPrefix/services/search';
  static const String nurses = '$apiPrefix/nurses';
  static const String nursesSearch = '$apiPrefix/nurses/search';
  static String nurseProfile(String nurseId) => '$nurses/$nurseId';
  static String nurseSlots(String nurseId) => '$nurses/$nurseId/slots';
  static String nurseTestimonials(String nurseId) =>
      '$nurses/$nurseId/testimonials';
  static const String matchingNurses = '$apiPrefix/matching/nurses';
  static const String matchingQuestionnaire =
      '$apiPrefix/matching/nurses/questionnaire';
  static const String careRequests = '$apiPrefix/care-requests';

  // Nurse self-service (Caregiver foundation)
  static const String nurseMe = '$apiPrefix/nurses/me';
  static const String nurseMeSkills = '$apiPrefix/nurses/me/skills';
  static const String nurseMeSlots = '$apiPrefix/nurses/me/slots';
  static String nurseMeSlot(String slotId) => '$nurseMeSlots/$slotId';

  // Bookings
  static const String bookings = '$apiPrefix/bookings';
  static const String bookingsMine = '$bookings/mine';
  static const String bookingsMineSearch = '$bookings/mine/search';
  static String booking(String id) => '$bookings/$id';
  static String bookingTimeline(String id) => '$bookings/$id/timeline';
  static String bookingCancel(String id) => '$bookings/$id/cancel';
  static String bookingReschedule(String id) => '$bookings/$id/reschedule';
  static String bookingAccept(String id) => '$bookings/$id/accept';
  static String bookingReject(String id) => '$bookings/$id/reject';
  static String bookingStart(String id) => '$bookings/$id/start';
  static String bookingComplete(String id) => '$bookings/$id/complete';

  // Conversations & attachments
  static const String conversations = '$apiPrefix/conversations';
  static String conversationMessages(String id) =>
      '$conversations/$id/messages';
  static String conversationAttachments(String id) =>
      '$conversations/$id/attachments';
  static String conversationAttachment(String id, String attachmentId) =>
      '$conversations/$id/attachments/$attachmentId';
  static String conversationRead(String id) => '$conversations/$id/read';

  // Pharmacies, prescriptions & orders
  static const String pharmaciesAvailable = '$apiPrefix/pharmacies/available';
  static const String prescriptions = '$apiPrefix/prescriptions';
  static const String prescriptionsMine = '$prescriptions/mine';
  static String prescription(String id) => '$prescriptions/$id';
  static String prescriptionFile(String id) => '$prescriptions/$id/file';
  static const String orders = '$apiPrefix/orders';
  static const String ordersMine = '$orders/mine';
  static String order(String id) => '$orders/$id';
  static String orderTimeline(String id) => '$orders/$id/timeline';
  static String orderConfirm(String id) => '$orders/$id/confirm';
  static String orderDecline(String id) => '$orders/$id/decline';

  // Notifications, push devices, posts, reviews & support
  static const String notifications = '$apiPrefix/notifications';
  static const String notificationsUnreadCount = '$notifications/unread-count';
  static const String notificationsReadAll = '$notifications/read-all';
  static String notificationRead(String id) => '$notifications/$id/read';
  static const String pushToken = '$apiPrefix/devices/push-token';
  static String pushTokenById(String id) => '$pushToken/$id';
  static const String posts = '$apiPrefix/posts';
  static const String reviews = '$apiPrefix/reviews';
  static const String reviewsMine = '$reviews/mine';
  static String review(String id) => '$reviews/$id';
  static String reviewBooking(String bookingId) =>
      '$reviews/bookings/$bookingId';
  static String reviewTestimonial(String id) => '$reviews/$id/testimonial';
  static String nurseReviewSummary(String nurseProfileId) =>
      '$reviews/nurses/$nurseProfileId/summary';
  static const String supportTickets = '$apiPrefix/support/tickets';
  static const String supportTicketsMine = '$supportTickets/mine';
  static String supportTicket(String id) => '$supportTickets/$id';
  static String supportTicketMessages(String id) =>
      '$supportTickets/$id/messages';

  // Probes
  static const String health = '/health';
  static const String healthReady = '/health/ready';
}
