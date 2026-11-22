//
//  SymbolLibrary.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import UIKit

/// Every SF Symbol name the app ships with, narrowed at runtime to the ones this
/// device can actually draw. The bundled list is the full SF Symbols 8 catalogue,
/// so a newer iOS reveals more symbols without an app update.
enum SymbolLibrary {
    /// The whole bundled list, unfiltered, in the order SF Symbols itself lists them.
    static let all: [String] = {
        if let names = bundledNames, !names.isEmpty {
            return names
        }

        return fallback
    }()

    /// The symbols this device can draw.
    static let available: [String] = all.filter { name in
        UIImage(systemName: name) != nil
    }

    /// The symbols worth showing before the reader searches for one.
    static let popular: [String] = [
        "star.fill", "heart.fill", "bolt.fill", "flame.fill", "sparkles",
        "checkmark.circle.fill", "xmark.circle.fill", "plus.circle.fill",
        "trash.fill", "pencil", "square.and.pencil", "folder.fill",
        "doc.text.fill", "book.fill", "bookmark.fill", "tag.fill",
        "bell.fill", "bell.badge.fill", "envelope.fill", "paperplane.fill",
        "message.fill", "phone.fill", "bubble.left.and.bubble.right.fill",
        "camera.fill", "photo.fill", "video.fill", "mic.fill",
        "music.note", "play.fill", "pause.fill", "speaker.wave.2.fill",
        "house.fill", "building.2.fill", "cart.fill", "bag.fill",
        "creditcard.fill", "gift.fill", "wand.and.stars", "paintbrush.fill",
        "scissors", "hammer.fill", "wrench.and.screwdriver.fill", "gearshape.fill",
        "person.fill", "person.2.fill", "figure.walk", "figure.run",
        "sun.max.fill", "moon.fill", "cloud.fill", "cloud.sun.rain.fill",
        "snowflake", "drop.fill", "wind", "thermometer.sun.fill",
        "map.fill", "location.fill", "globe", "airplane",
        "car.fill", "bus.fill", "tram.fill", "bicycle",
        "clock.fill", "calendar", "alarm.fill", "timer",
        "lock.fill", "key.fill", "shield.fill", "eye.fill",
        "magnifyingglass", "link", "wifi", "antenna.radiowaves.left.and.right",
        "square.grid.2x2.fill", "rectangle.stack.fill", "circle.grid.3x3.fill",
        "chart.bar.fill", "chart.pie.fill", "waveform.path.ecg",
        "gamecontroller.fill", "headphones", "apple.logo", "leaf.fill"
    ]

    // MARK: - Loading

    private static var bundledNames: [String]? {
        let candidates: [URL?] = [
            Bundle.main.url(forResource: "SFSymbols", withExtension: "txt", subdirectory: "Resources"),
            Bundle.main.url(forResource: "SFSymbols", withExtension: "txt")
        ]

        for url in candidates.compactMap({ $0 }) {
            guard let text = try? String(contentsOf: url, encoding: .utf8) else { continue }

            let names = text
                .split(separator: "\n")
                .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
                .filter { !$0.isEmpty }
                .map { String($0) }

            if !names.isEmpty {
                return names
            }
        }

        return nil
    }

    /// A small set of well-known names, used only if the bundled list cannot be read.
    private static let fallback: [String] = [
        "square.and.arrow.up", "square.and.arrow.up.fill", "square.and.arrow.down",
        "square.and.pencil", "pencil", "pencil.circle.fill", "eraser.fill",
        "trash.fill", "folder.fill", "folder.badge.plus", "doc.text.fill",
        "doc.on.doc.fill", "book.fill", "bookmark.fill", "bookmark",
        "star.fill", "star", "star.circle.fill", "heart.fill", "heart",
        "bolt.fill", "flame.fill", "sparkles", "wand.and.stars", "paintbrush.fill",
        "checkmark.circle.fill", "checkmark.seal.fill", "xmark.circle.fill",
        "plus.circle.fill", "minus.circle.fill", "info.circle.fill",
        "questionmark.circle.fill", "exclamationmark.triangle.fill",
        "bell.fill", "bell.badge.fill", "bell.slash.fill",
        "envelope.fill", "envelope.open.fill", "paperplane.fill",
        "message.fill", "bubble.left.fill", "bubble.right.fill",
        "bubble.left.and.bubble.right.fill", "quote.bubble.fill",
        "phone.fill", "phone.down.fill", "video.fill", "mic.fill", "mic.slash.fill",
        "camera.fill", "photo.fill", "photo.on.rectangle", "rectangle.stack.fill",
        "play.fill", "pause.fill", "stop.fill", "backward.fill", "forward.fill",
        "speaker.wave.2.fill", "speaker.slash.fill", "music.note", "music.note.list",
        "headphones", "gamecontroller.fill", "tv.fill", "airplayvideo",
        "house.fill", "building.2.fill", "cart.fill", "bag.fill",
        "creditcard.fill", "gift.fill", "tag.fill", "banknote.fill",
        "person.fill", "person.2.fill", "person.crop.circle.fill", "person.badge.plus",
        "figure.walk", "figure.run", "figure.wave", "figure.strengthtraining.traditional",
        "sun.max.fill", "sun.max", "sun.min.fill", "moon.fill", "moon.stars.fill",
        "cloud.fill", "cloud.sun.fill", "cloud.rain.fill", "cloud.bolt.rain.fill",
        "cloud.snow.fill", "cloud.fog.fill", "snowflake", "drop.fill", "wind",
        "tornado", "hurricane", "thermometer.sun.fill", "thermometer.snowflake",
        "rainbow", "sparkle", "humidity.fill",
        "map.fill", "map", "location.fill", "location.circle.fill", "globe",
        "airplane", "car.fill", "bus.fill", "tram.fill", "bicycle", "fuelpump.fill",
        "clock.fill", "clock", "calendar", "calendar.badge.clock", "alarm.fill", "timer",
        "hourglass", "stopwatch.fill",
        "lock.fill", "lock.open.fill", "key.fill", "shield.fill", "shield.lefthalf.filled",
        "eye.fill", "eye.slash.fill", "hand.raised.fill", "touchid",
        "magnifyingglass", "magnifyingglass.circle.fill", "link", "wifi", "wifi.slash",
        "antenna.radiowaves.left.and.right", "bolt.horizontal.fill",
        "square.grid.2x2.fill", "square.grid.3x3.fill", "circle.grid.3x3.fill",
        "rectangle.grid.2x2.fill", "rectangle.split.3x3.fill", "circle.hexagongrid.fill",
        "chart.bar.fill", "chart.bar.xaxis", "chart.pie.fill", "chart.line.uptrend.xyaxis",
        "waveform", "waveform.path.ecg", "gauge", "gauge.with.dots.needle.67percent",
        "slider.horizontal.3", "dial.medium.fill", "switch.2",
        "textformat", "textformat.size", "bold", "italic", "underline",
        "list.bullet", "list.number", "text.alignleft", "text.aligncenter",
        "character.book.closed.fill", "book.closed.fill", "graduationcap.fill",
        "lightbulb.fill", "lightbulb.max.fill", "eye.circle.fill",
        "paintpalette.fill", "swatchpalette.fill", "drop.halffull",
        "cube.fill", "cube.transparent", "square.stack.3d.up.fill",
        "giftcard.fill", "ticket.fill", "theatermasks.fill", "film.fill",
        "crown.fill", "rosette", "medal.fill", "trophy.fill",
        "flag.fill", "flag.checkered", "map.circle.fill",
        "leaf.fill", "tree.fill", "camera.macro", "pawprint.fill",
        "ant.fill", "ladybug.fill", "bird.fill", "fish.fill",
        "carrot.fill", "cup.and.saucer.fill", "fork.knife", "takeoutbag.and.cup.and.straw.fill",
        "birthday.cake.fill", "wineglass.fill", "mug.fill",
        "cross.case.fill", "pills.fill", "stethoscope", "bandage.fill",
        "face.smiling", "hand.thumbsup.fill", "hand.thumbsdown.fill",
        "apple.logo", "swift", "terminal.fill", "chevron.left.forwardslash.chevron.right",
        "cpu.fill", "memorychip.fill", "externaldrive.fill", "internaldrive.fill",
        "printer.fill", "scanner.fill", "keyboard.fill", "computermouse.fill",
        "iphone", "ipad", "laptopcomputer", "applewatch", "airpods",
        "arrow.up", "arrow.down", "arrow.left", "arrow.right",
        "arrow.up.right", "arrow.down.left", "arrow.triangle.2.circlepath",
        "arrow.clockwise", "arrow.counterclockwise", "arrow.uturn.backward",
        "chevron.up", "chevron.down", "chevron.left", "chevron.right",
        "ellipsis", "ellipsis.circle.fill", "line.3.horizontal", "xmark",
        "checkmark", "plus", "minus", "equal",
        "circle.fill", "circle", "square.fill", "square", "triangle.fill",
        "diamond.fill", "hexagon.fill", "octagon.fill", "capsule.fill",
        "seal.fill", "shield.checkered", "circle.dashed", "square.dashed"
    ].filter { UIImage(systemName: $0) != nil }
}
