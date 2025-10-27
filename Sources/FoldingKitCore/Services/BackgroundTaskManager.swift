import BackgroundTasks
import Foundation

/// Background task scheduling (DISABLED by default)
///
/// This stub provides infrastructure for background refresh and processing tasks.
/// All implementation code is commented out to avoid requiring Info.plist configuration.
///
/// ## To Enable Background Tasks:
///
/// 1. **Add Capability in Xcode:**
///    - Select target → Signing & Capabilities → + Capability → Background Modes
///    - Enable "Background fetch" and/or "Background processing"
///
/// 2. **Register Task Identifiers in Info.plist:**
///    - Add key: `BGTaskSchedulerPermittedIdentifiers` (Array)
///    - Add identifier: `com.foldingsky.foldingkit.refresh` (for app refresh)
///    - Add identifier: `com.foldingsky.foldingkit.processing` (for processing tasks)
///
/// 3. **Uncomment Implementation:**
///    - Uncomment methods below
///    - Call `registerTasks()` in FoldingKitApp.init()
///
/// 4. **Schedule Tasks:**
///    - Call `scheduleAppRefresh()` when app enters background
///    - Call `scheduleProcessing()` for long-running tasks
///
/// 5. **Test Background Tasks:**
///    - Use `e -l objc -- (void)[[BGTaskScheduler sharedScheduler]
/// _simulateLaunchForTaskWithIdentifier:@"com.foldingsky.foldingkit.refresh"]` in debugger
///    - Verify task executes and completes
///
/// See docs/APP_SERVICES.md for detailed setup guide.
public final class BackgroundTaskManager: Sendable {
    public static let shared = BackgroundTaskManager()

    private let appRefreshIdentifier = "com.foldingsky.foldingkit.refresh"
    private let processingIdentifier = "com.foldingsky.foldingkit.processing"

    private init() {}

    /*
     /// Register background task handlers
     /// Call this once during app initialization
     public func registerTasks() {
         BGTaskScheduler.shared.register(
             forTaskWithIdentifier: appRefreshIdentifier,
             using: nil
         ) { task in
             self.handleAppRefresh(task: task as! BGAppRefreshTask)
         }

         BGTaskScheduler.shared.register(
             forTaskWithIdentifier: processingIdentifier,
             using: nil
         ) { task in
             self.handleProcessing(task: task as! BGProcessingTask)
         }

         Debug.log("✅ Background tasks registered")
     }

     /// Schedule background app refresh (short-duration task)
     /// Call this when app enters background
     public func scheduleAppRefresh() {
         let request = BGAppRefreshTaskRequest(identifier: appRefreshIdentifier)
         request.earliestBeginDate = Date(timeIntervalSinceNow: 15 * 60) // 15 minutes

         do {
             try BGTaskScheduler.shared.submit(request)
             Debug.log("📅 App refresh scheduled")
         } catch {
             Debug.log("❌ Failed to schedule app refresh: \(error.localizedDescription)")
         }
     }

     /// Schedule background processing task (long-duration task)
     /// Use for tasks that may take several minutes
     public func scheduleProcessing(requiresNetwork: Bool = false, requiresExternalPower: Bool = false) {
         let request = BGProcessingTaskRequest(identifier: processingIdentifier)
         request.requiresNetworkConnectivity = requiresNetwork
         request.requiresExternalPower = requiresExternalPower
         request.earliestBeginDate = Date(timeIntervalSinceNow: 60 * 60) // 1 hour

         do {
             try BGTaskScheduler.shared.submit(request)
             Debug.log("📅 Processing task scheduled")
         } catch {
             Debug.log("❌ Failed to schedule processing: \(error.localizedDescription)")
         }
     }

     /// Handle app refresh task (quick background updates)
     private func handleAppRefresh(task: BGAppRefreshTask) {
         Debug.log("🔄 Handling app refresh")

         scheduleAppRefresh() // Reschedule for next time

         task.expirationHandler = {
             Debug.log("⏰ App refresh expired")
         }

         Task {
             // TODO: Perform quick data refresh
             // Example: Check for new messages, sync small data

             await Task.sleep(seconds: 5) // Simulate work

             task.setTaskCompleted(success: true)
             Debug.log("✅ App refresh completed")
         }
     }

     /// Handle processing task (longer background work)
     private func handleProcessing(task: BGProcessingTask) {
         Debug.log("⚙️ Handling processing task")

         scheduleProcessing() // Reschedule for next time

         task.expirationHandler = {
             Debug.log("⏰ Processing task expired")
         }

         Task {
             // TODO: Perform heavy processing
             // Example: Process images, sync large datasets, ML inference

             await Task.sleep(seconds: 30) // Simulate work

             task.setTaskCompleted(success: true)
             Debug.log("✅ Processing task completed")
         }
     }
     */
}

extension Task where Success == Never, Failure == Never {
    static func sleep(seconds: TimeInterval) async {
        try? await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
    }
}
