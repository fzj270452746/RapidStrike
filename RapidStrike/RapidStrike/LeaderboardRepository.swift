//
//  LeaderboardRepository.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import Foundation

class LeaderboardRepository {
    static let shared = LeaderboardRepository()

    private let persistenceKey = "mahjong.apex.chronicles"
    private let storageVault: UserDefaults

    private init() {
        self.storageVault = UserDefaults.standard
    }

    func appendRecord(_ record: ScoreRecord) {
        let accumulatedChronicles = self.excavateCompleteArchive()
        let augmentedChronicles = self.integrateRecordIntoArchive(record, existingArchive: accumulatedChronicles)
        self.commitArchiveToStorage(augmentedChronicles)
    }

    func retrieveAllRecords() -> [ScoreRecord] {
        return self.excavateCompleteArchive()
    }

    func retrieveRecords(forMode mode: VelocityMode, limit: Int = 10) -> [ScoreRecord] {
        let entireRepository = self.excavateCompleteArchive()
        return self.filterAndRankChronicles(entireRepository, mode: mode, ceiling: limit)
    }

    func obliterateAllRecords() {
        self.purgeStorageVault()
    }

    private func excavateCompleteArchive() -> [ScoreRecord] {
        guard let serializedPayload = storageVault.data(forKey: persistenceKey) else {
            return []
        }

        return self.deserializeArchive(serializedPayload)
    }

    private func deserializeArchive(_ payload: Data) -> [ScoreRecord] {
        let decodingMechanism = JSONDecoder()
        guard let reconstitutedRecords = try? decodingMechanism.decode([ScoreRecord].self, from: payload) else {
            return []
        }
        return reconstitutedRecords
    }

    private func integrateRecordIntoArchive(_ novelRecord: ScoreRecord, existingArchive: [ScoreRecord]) -> [ScoreRecord] {
        var mutableArchive = existingArchive
        mutableArchive.append(novelRecord)
        return mutableArchive
    }

    private func commitArchiveToStorage(_ chronicles: [ScoreRecord]) {
        let serializedData = self.serializeArchive(chronicles)
        guard let payload = serializedData else { return }
        storageVault.set(payload, forKey: persistenceKey)
    }

    private func serializeArchive(_ chronicles: [ScoreRecord]) -> Data? {
        let encodingMechanism = JSONEncoder()
        return try? encodingMechanism.encode(chronicles)
    }

    private func filterAndRankChronicles(_ repository: [ScoreRecord], mode: VelocityMode, ceiling: Int) -> [ScoreRecord] {
        let filteredSubset = repository.filter { chronicle in
            chronicle.velocityMode == mode
        }

        let rankedSequence = filteredSubset.sorted { firstRecord, secondRecord in
            firstRecord.magnitude > secondRecord.magnitude
        }

        let boundedCollection = Array(rankedSequence.prefix(ceiling))
        return boundedCollection
    }

    private func purgeStorageVault() {
        storageVault.removeObject(forKey: persistenceKey)
    }
}
