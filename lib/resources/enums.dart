enum AppMenuEnums {
  home_appbar,
  profile,
  notification,
  sync,
  dashboard,
  efficiency_tracker,
  visit_analytics,
  task_manager,
  ta_da,
  my_boundary,
  lead_management,
  visit_planning,
  feedback,
  reports,

  create_visit_plan,
  manage_visit_plan,
  reschedule_visit_plan,
  my_task,
  approve_visit_plan,

  dealer,
  showroom,
  customer,
  warehouse,
  miscellaneous,
  service_center,
  create_tada,
  approved,
  requested,
  pending,
  waiting_for_approval,

  allocatedTasks,
  assignedTasks,
  pendingTasks,

  visit_variance_person,
  assessment,
  visit_variance_type,
  ta_da_claim,
  visit_variance_client


}

enum AlertType { success, info, error, warning, lal }

enum AttendanceType { initialStatus, checkIn, checkOut }

enum DistributionPointsPerformanceProgress { upwards, downward }

enum PerformanceType { STT, BCP, SR, GF }

enum IconsType { icons, svg, png, string }

enum DashboardNavigator {
  visitAnalysis,
  taskManagement,
  feedbackScreen,
  visitPlanning,
  leadManagement,
  myBoundary,
  efficiency,
  dashboard,
  reports
}

enum CreateVisitPlanType { dealer, showrooms, customer, warehouse, miscellaneous,service_center }

enum VisitPlanType { allocatedTasks, assignedTasks, pendingTasks, }

enum TableHeaderAlignment { start, center, end }

enum TodoPageButtonLoader { addUpdate, delete, complete }

enum StatusType { done, pending }

enum CreateVisitSelectForType { self,other,subordinates }

enum TaskManagementStatusType { bottomUpVisitPLan, reScheduledVisitPlan }

enum ApproveStatusType { pending, approved, declined }
enum CompleteStatusType {success, pending, canceled, tada, done}
enum FeedbackType { received, given }

enum FileType { png, jpg, jpeg, pdf }

enum MyBoundaryType { sfLocationMapping, showroomMapping }
