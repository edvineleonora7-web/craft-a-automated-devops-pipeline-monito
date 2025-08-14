import Foundation

// Data model for DevOps pipeline
struct Pipeline {
    let id: UUID
    let name: String
    let stages: [Stage]
}

// Data model for each stage in the pipeline
struct Stage {
    let id: UUID
    let name: String
    let status: Status
    let startTime: Date
    let endTime: Date?
}

// Enum for stage status
enum Status: String {
    case pending
    case inProgress
    case success
    case failed
}

// Data model for pipeline monitor
struct Monitor {
    let id: UUID
    let pipeline: Pipeline
    let lastChecked: Date
    let nextCheck: Date
    let notifyOnFail: Bool
}

// Data model for notification
struct Notification {
    let id: UUID
    let message: String
    let sentTime: Date
}

// Data model for pipeline execution history
struct ExecutionHistory {
    let id: UUID
    let pipeline: Pipeline
    let startTime: Date
    let endTime: Date
    let status: Status
}