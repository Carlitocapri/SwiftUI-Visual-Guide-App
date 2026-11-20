//
//  ChapterDetailView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ChapterDetailView: View {
    let chapter: Chapter

    @EnvironmentObject private var progress: ProgressStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header

                ForEach(chapter.lessons) { lesson in
                    NavigationLink {
                        LessonView(lesson: lesson)
                    } label: {
                        LessonRow(
                            index: index(of: lesson) + 1,
                            lesson: lesson,
                            done: progress.isCompleted(lesson.id),
                            tint: chapter.tint
                        )
                    }
                    .buttonStyle(.plain)
                }

                practiceCard
            }
            .padding(20)
            .padding(.bottom, 20)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(chapter.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var practiceCard: some View {
        let total = Challenges.questions(for: chapter.id).count
        let score = progress.challengeScore(for: chapter.id)

        return NavigationLink {
            ChallengeView(chapter: chapter)
        } label: {
            HStack(spacing: 14) {
                Image(systemName: "checklist")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 50, height: 50)
                    .background(chapter.tint, in: .rect(cornerRadius: 16))

                VStack(alignment: .leading, spacing: 4) {
                    Text("Practice challenge")
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Text(practiceSubtitle(score: score, total: total))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .multilineTextAlignment(.leading)
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
            .padding(14)
            .hudSurface(radius: 18, tint: chapter.tint)
        }
        .buttonStyle(.plain)
    }

    private func practiceSubtitle(score: Int?, total: Int) -> String {
        if total == 0 {
            return "Coming soon"
        }
        guard let score else {
            return "\(total) questions · earn the chapter"
        }
        return score == total
            ? "Mastered · \(score) of \(total)"
            : "Best \(score) of \(total) · try again"
    }

    private func index(of lesson: Lesson) -> Int {
        chapter.lessons.firstIndex { $0.id == lesson.id } ?? 0
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 14) {
                Image(systemName: chapter.symbol)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 56, height: 56)
                    .background(chapter.tint, in: .rect(cornerRadius: 18))

                VStack(alignment: .leading, spacing: 3) {
                    Text(chapter.title)
                        .font(.title2.weight(.bold))
                    Text("\(progress.completedCount(in: chapter)) of \(chapter.lessons.count) learned")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 0)
            }

            Text(chapter.subtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            ProgressBar(value: progress.fractionComplete(in: chapter), tint: chapter.tint)
                .padding(.top, 2)
        }
        .padding(16)
        .hudSurface(radius: Theme.cardRadius, tint: chapter.tint)
    }
}

struct LessonRow: View {
    let index: Int
    let lesson: Lesson
    let done: Bool
    let tint: Color

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(done ? tint : tint.opacity(0.12))
                    .frame(width: 32, height: 32)

                if done {
                    Image(systemName: "checkmark")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.white)
                } else {
                    Text("\(index)")
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundStyle(tint)
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(lesson.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)

                Text(lesson.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 4)

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(14)
        .hudSurface(radius: 18, tint: tint)
    }
}

#Preview {
    NavigationStack {
        ChapterDetailView(chapter: FoundationsChapter.chapter)
            .environmentObject(ProgressStore())
    }
}
