import Foundation
import AVFoundation
import UserNotifications

class PermissionsService {
    func requestMicrophonePermission(completion: @escaping (Bool) -> Void) {
        AVAudioSession.sharedInstance().requestRecordPermission { granted in
            DispatchQueue.main.async {
                completion(granted)
            }
        }
    }

    func requestNotificationsPermission(completion: @escaping (Bool) -> Void) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Error requesting notifications permission: \(error)")
                    completion(false)
                } else {
                    completion(granted)
                }
            }
        }
    }
}
