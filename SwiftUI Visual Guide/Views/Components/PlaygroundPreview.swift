//
//  PlaygroundPreview.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Applies a part's chosen animation, or nothing at all.
@ViewBuilder
func playgroundAnimated<Content: View>(
    _ part: PlaygroundPart,
    @ViewBuilder content: () -> Content
) -> some View {
    let contentView = content()

    if part.animation == .none {
        contentView
    } else {
        PhaseAnimator([false, true]) { phase in
            playgroundEffect(contentView, animation: part.animation, phase: phase)
        } animation: { _ in
            part.animation.curve
        }
    }
}

/// Each kind of motion, applied to the content for one phase of the loop.
@ViewBuilder
private func playgroundEffect<Content: View>(
    _ content: Content,
    animation: PlaygroundAnimation,
    phase: Bool
) -> some View {
    switch animation {
    case .pulse:
        content.scaleEffect(phase ? 1.09 : 1)

    case .squash:
        content.scaleEffect(x: phase ? 1.08 : 0.94, y: phase ? 0.94 : 1.08)

    case .float:
        content.offset(y: phase ? -7 : 7)

    case .drift:
        content.offset(x: phase ? 9 : -9)

    case .swing:
        content.rotationEffect(.degrees(phase ? 8 : -8))

    case .tilt:
        content.rotation3DEffect(
            .degrees(phase ? 22 : -22),
            axis: (x: 0, y: 1, z: 0),
            perspective: 0.6
        )

    case .fade:
        content.opacity(phase ? 0.35 : 1)

    case .none:
        content
    }
}

/// Wraps a part in Liquid Glass when the reader turns it on.
struct GlassSurface: ViewModifier {
    let enabled: Bool

    @ViewBuilder
    func body(content: Content) -> some View {
        if enabled {
            content.glassEffect(.regular, in: .rect(cornerRadius: 16))
        } else {
            content
        }
    }
}

/// The drop shadow and blur sliders on the inspector, applied together.
struct PartEffects: ViewModifier {
    let shadowRadius: Double
    let blurRadius: Double

    func body(content: Content) -> some View {
        content
            .shadow(
                color: .black.opacity(shadowRadius > 0.01 ? 0.22 : 0),
                radius: CGFloat(shadowRadius),
                y: CGFloat(shadowRadius / 3)
            )
            .blur(radius: CGFloat(blurRadius))
    }
}

/// The live rendering of the whole stack tree.
struct PlaygroundPreview: View {
    let document: PlaygroundDocument

    var body: some View {
        Group {
            if document.root.children.isEmpty {
                Text("Empty stack")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                PlaygroundStackView(part: document.root, cornerRadius: document.cornerRadius)
                    .frame(maxWidth: .infinity)
            }
        }
    }
}

/// One stack, rendering its children — and any stacks among them — in place.
struct PlaygroundStackView: View {
    let part: PlaygroundPart
    let cornerRadius: Double

    var body: some View {
        playgroundAnimated(part) {
            content
        }
    }

    private var content: some View {
        Group {
            switch part.kind {
            case .vStack:
                VStack(spacing: CGFloat(part.spacing)) { children }
            case .zStack:
                ZStack { children }
            default:
                HStack(spacing: CGFloat(part.spacing)) { children }
            }
        }
        .padding(CGFloat(part.padding))
        .padding(part.background == nil ? 0 : 8)
        .background(
            (part.background?.color ?? Color.clear).opacity(part.background == nil ? 0 : 0.18),
            in: .rect(cornerRadius: 12)
        )
        .modifier(GlassSurface(enabled: part.glass))
        .modifier(PartEffects(shadowRadius: part.shadowRadius, blurRadius: part.blurRadius))
        .scaleEffect(part.scale)
        .rotationEffect(.degrees(part.rotation))
        .offset(x: CGFloat(part.offsetX), y: CGFloat(part.offsetY))
        .opacity(part.opacity)
    }

    private var children: some View {
        ForEach(part.children) { child in
            childView(child)
        }
    }

    @ViewBuilder
    private func childView(_ child: PlaygroundPart) -> some View {
        if child.isStack {
            AnyView(PlaygroundStackView(part: child, cornerRadius: cornerRadius))
        } else {
            PlaygroundLeafView(part: child, cornerRadius: cornerRadius)
        }
    }
}

/// A single non-stack piece.
struct PlaygroundLeafView: View {
    let part: PlaygroundPart
    let cornerRadius: Double

    var body: some View {
        playgroundAnimated(part) {
            content
        }
    }

    private var content: some View {
        Group {
            switch part.kind {
            case .text:
                Text(part.text)
                    .font(part.textFont)

            case .image:
                Image(systemName: part.symbol)
                    .font(.system(size: part.size))
                    .foregroundStyle(part.tint.color)

            case .circle:
                shapeView(Circle(), part: part)

            case .ellipse:
                shapeView(Ellipse(), part: part)

            case .rectangle:
                shapeView(Rectangle(), part: part)

            case .capsule:
                shapeView(Capsule(), part: part)

            case .roundedRectangle:
                shapeView(RoundedRectangle(cornerRadius: CGFloat(part.cornerRadius)), part: part)

            case .gradient:
                RoundedRectangle(cornerRadius: CGFloat(part.cornerRadius))
                    .fill(
                        LinearGradient(
                            colors: [part.tint.color, part.gradientEnd.color],
                            startPoint: part.gradientStart,
                            endPoint: part.gradientEndPoint
                        )
                    )
                    .frame(width: part.shapeSize.width, height: part.shapeSize.height)

            case .photo:
                Image(systemName: part.symbol)
                    .font(.system(size: part.size * 0.34))
                    .foregroundStyle(part.tint.color)
                    .frame(width: part.shapeSize.width, height: part.shapeSize.height)
                    .background(
                        part.tint.color.opacity(0.15),
                        in: .rect(cornerRadius: CGFloat(part.cornerRadius))
                    )

            case .spacer:
                Spacer()

            case .drawing:
                Canvas { context, size in
                    for stroke in part.strokes {
                        guard let first = stroke.points.first else { continue }

                        var path = Path()
                        path.move(to: CGPoint(x: first.x * size.width, y: first.y * size.height))

                        for point in stroke.points.dropFirst() {
                            path.addLine(to: CGPoint(x: point.x * size.width, y: point.y * size.height))
                        }

                        context.stroke(
                            path,
                            with: .color(part.tint.color),
                            style: StrokeStyle(lineWidth: part.lineWidth, lineCap: .round, lineJoin: .round)
                        )

                        if stroke.points.count == 1 {
                            let dot = CGRect(
                                x: first.x * size.width - part.lineWidth / 2,
                                y: first.y * size.height - part.lineWidth / 2,
                                width: part.lineWidth,
                                height: part.lineWidth
                            )
                            context.fill(Path(ellipseIn: dot), with: .color(part.tint.color))
                        }
                    }
                }
                .frame(width: part.drawingSize.width, height: part.drawingSize.height)

            case .hStack, .vStack, .zStack:
                EmptyView()
            }
        }
        .padding(CGFloat(part.padding))
        .padding(part.background == nil ? 0 : 8)
        .background(
            (part.background?.color ?? Color.clear).opacity(part.background == nil ? 0 : 0.18),
            in: .rect(cornerRadius: 12)
        )
        .modifier(GlassSurface(enabled: part.glass))
        .modifier(PartEffects(shadowRadius: part.shadowRadius, blurRadius: part.blurRadius))
        .scaleEffect(part.scale)
        .rotationEffect(.degrees(part.rotation))
        .offset(x: CGFloat(part.offsetX), y: CGFloat(part.offsetY))
        .opacity(part.opacity)
    }

    /// Fill or outline, whichever the reader chose for this shape.
    private func shapeView<S: InsettableShape>(_ shape: S, part: PlaygroundPart) -> some View {
        Group {
            if let strokeTint = part.strokeTint, part.outlineInside {
                shape.strokeBorder(
                    strokeTint.color,
                    style: StrokeStyle(
                        lineWidth: part.strokeWidth,
                        lineCap: .round,
                        lineJoin: .round,
                        dash: part.outlineStyle.dash
                    )
                )
            } else if let strokeTint = part.strokeTint {
                shape.stroke(
                    strokeTint.color,
                    style: StrokeStyle(
                        lineWidth: part.strokeWidth,
                        lineCap: .round,
                        lineJoin: .round,
                        dash: part.outlineStyle.dash
                    )
                )
            } else {
                shape.fill(part.tint.color)
            }
        }
        .frame(width: part.shapeSize.width, height: part.shapeSize.height)
    }
}


#Preview {
    ScrollView {
        VStack(spacing: 22) {
            PlaygroundPreview(document: .starter)

            PlaygroundStackView(part: PlaygroundDocument.starter.root, cornerRadius: 18)

            PlaygroundLeafView(
                part: PlaygroundPart(kind: .roundedRectangle, tint: .pink, strokeTint: .indigo, strokeWidth: 3),
                cornerRadius: 18
            )
        }
        .padding(20)
    }
    .previewStores()
}
