//
//  GlossaryView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct GlossaryEntry: Identifiable {
    let id = UUID()
    let name: String
    let signature: String
    let note: String
    let category: String
}

enum Glossary {
    static let catViews = "Views"
    static let catText = "Text & typography"
    static let catLayout = "Layout"
    static let catShapes = "Shapes & effects"
    static let catColour = "Colour & appearance"
    static let catNavigation = "Lists & navigation"
    static let catInteraction = "Interaction"
    static let catState = "State & data"
    static let catAnimation = "Animation"
    static let catSystem = "Accessibility & system"
    static let catModern = "iOS 26 & newer"
    static let catAdvanced = "Advanced SwiftUI"

    static let categories = [
        catViews,
        catText,
        catLayout,
        catShapes,
        catColour,
        catNavigation,
        catInteraction,
        catState,
        catAnimation,
        catSystem,
        catModern,
        catAdvanced
    ]

    private static func e(_ name: String, _ signature: String, _ note: String, _ category: String) -> GlossaryEntry {
        GlossaryEntry(name: name, signature: signature, note: note, category: category)
    }

    static let entries: [GlossaryEntry] = [
        // MARK: Views
        e("Text", "Text(\"Hello\")", "Draws a string. `.font()`, `.foregroundStyle()` and the text modifiers below shape it.", catViews),
        e("Label", "Label(\"Favourite\", systemImage: \"heart.fill\")", "An icon and a title as one view; `.labelStyle` decides which of the two shows.", catViews),
        e("Image", "Image(systemName: \"star.fill\")", "An SF Symbol or an asset from the catalog. Symbols take their size from `.font()`.", catViews),
        e("Button", "Button(\"Tap\") { }", "A tappable view with an action closure. Its label can be any view you like.", catViews),
        e("Toggle", "Toggle(\"On\", isOn: $on)", "A switch bound to a Bool, with the label reading as its title.", catViews),
        e("Slider", "Slider(value: $level, in: 0...1)", "A draggable number between two bounds. Ideal for live tweaking.", catViews),
        e("Stepper", "Stepper(\"Guests: \\(count)\", value: $count, in: 0...10)", "Plus and minus buttons for a small integer, with the value shown in the label.", catViews),
        e("TextField", "TextField(\"Name\", text: $name)", "One line of editable text. The placeholder shows while it is empty.", catViews),
        e("SecureField", "SecureField(\"Password\", text: $secret)", "Like a TextField, but every character is masked as it is typed.", catViews),
        e("TextEditor", "TextEditor(text: $notes)", "A multi-line editor that fills the space it is given — good for notes, not for one line.", catViews),
        e("Picker", "Picker(\"Pick\", selection: $choice) { }", "One choice out of a set. `.pickerStyle` switches between a menu, a wheel and segments.", catViews),
        e("DatePicker", "DatePicker(\"Day\", selection: $date, displayedComponents: .date)", "A calendar, wheel or compact field for choosing a date, bound to a Date.", catViews),
        e("ProgressView", "ProgressView(value: 0.6)", "A determinate bar with a value, or a spinner when you give it none.", catViews),
        e("Menu", "Menu(\"Options\") { Button(\"Rename\") { } }", "A button that reveals a list of actions when tapped.", catViews),
        e("Link", "Link(\"Apple\", destination: url)", "A tappable view that opens a URL outside the app, in the browser or a matching app.", catViews),
        e("Divider", "Divider()", "A hairline rule between two views, oriented by the stack it sits in.", catViews),

        // MARK: Text & typography
        e(".font", ".font(.title2)", "Typeface and size: a text style like `.headline`, or `.system(size:weight:design:)`.", catText),
        e(".fontWeight", ".fontWeight(.semibold)", "The weight of the current font, from `.ultraLight` to `.black`.", catText),
        e(".fontDesign", ".fontDesign(.serif)", "Default, serif, rounded or monospaced letterforms, without changing the size.", catText),
        e(".bold", ".bold()", "A bolder version of whatever font is already applied.", catText),
        e(".italic", ".italic()", "Slants the text. It stacks with bold and with any custom font.", catText),
        e(".underline", ".underline(true, color: .blue)", "A line under the text; the colour is optional.", catText),
        e(".strikethrough", ".strikethrough()", "A line through the text — the everyday way to show something is done.", catText),
        e(".foregroundStyle", ".foregroundStyle(.secondary)", "The colour of text and icons. Takes a Color, a material or a hierarchical style.", catText),
        e(".kerning", ".kerning(2)", "Extra space between pairs of letters, which suits headings and all-caps labels.", catText),
        e(".tracking", ".tracking(2)", "Extra space after every character. Unlike kerning it applies between all of them.", catText),
        e(".lineSpacing", ".lineSpacing(6)", "Air between the lines of a paragraph that wraps.", catText),
        e(".multilineTextAlignment", ".multilineTextAlignment(.center)", "Where wrapped lines line up: leading, centre or trailing.", catText),
        e(".lineLimit", ".lineLimit(2)", "Caps how many lines a paragraph may take. The overflow is truncated.", catText),
        e(".truncationMode", ".truncationMode(.middle)", "Where the ellipsis goes when text does not fit: the end, the start or the middle.", catText),
        e(".minimumScaleFactor", ".minimumScaleFactor(0.6)", "Lets text shrink to fit instead of truncating, down to a fraction of its size.", catText),
        e(".textCase", ".textCase(.uppercase)", "Uppercases or lowercases the text without touching the stored string.", catText),
        e(".monospacedDigit", ".monospacedDigit()", "Gives every digit the same width, so numbers stop jittering as they change.", catText),

        // MARK: Layout
        e("VStack", "VStack(spacing: 12) { }", "Lays children out vertically, from the top down.", catLayout),
        e("HStack", "HStack(alignment: .top) { }", "Lays children out horizontally, from leading to trailing.", catLayout),
        e("ZStack", "ZStack { }", "Layers children back to front, all centred by default.", catLayout),
        e("LazyVStack", "LazyVStack { }", "A vertical stack that only builds the children it needs — use it inside a ScrollView.", catLayout),
        e("LazyHStack", "LazyHStack { }", "A horizontal lazy stack, for long rows inside a horizontal ScrollView.", catLayout),
        e("LazyVGrid", "LazyVGrid(columns: [GridItem(.flexible())]) { }", "Columns that wrap into rows and only build the cells they need.", catLayout),
        e("LazyHGrid", "LazyHGrid(rows: [GridItem(.fixed(80))]) { }", "Rows that scroll sideways in columns — a shelf rather than a grid.", catLayout),
        e("Grid", "Grid { GridRow { } }", "A fixed grid you lay out yourself; unlike a lazy grid it aligns rows and columns with each other.", catLayout),
        e("ViewThatFits", "ViewThatFits { Wide(); Narrow() }", "Shows the first child that fits the space, so one screen works on every width.", catLayout),
        e("GeometryReader", "GeometryReader { proxy in }", "Hands a view its proposed size. Powerful, and easy to overuse.", catLayout),
        e("Spacer", "Spacer()", "Eats the free space in a stack to push views apart.", catLayout),
        e(".padding", ".padding(16)", "Space inside the view's own bounds, on every side by default.", catLayout),
        e(".frame", ".frame(width: 200, height: 120)", "A fixed size — or `.frame(maxWidth: .infinity)` to fill the parent.", catLayout),
        e(".fixedSize", ".fixedSize()", "Uses the view's ideal size and ignores the space it was offered, even if it overflows.", catLayout),
        e(".layoutPriority", ".layoutPriority(1)", "When space is short, the higher priority view keeps its size and the others compress.", catLayout),
        e(".offset", ".offset(x: 10, y: -4)", "Moves a view from where it was laid out, without changing the layout for anything else.", catLayout),
        e(".position", ".position(x: 40, y: 60)", "Pins the view's centre to a point inside its parent, ignoring the space it would have taken.", catLayout),
        e(".scaleEffect", ".scaleEffect(1.3)", "Scales the rendered view up or down without changing the space it reserves.", catLayout),
        e(".rotationEffect", ".rotationEffect(.degrees(20))", "Spins a view around its anchor point — for stickers, badges and playful accents.", catLayout),
        e(".rotation3DEffect", ".rotation3DEffect(.degrees(55), axis: (x: 0, y: 1, z: 0))", "Tilts a view in three dimensions, which reads as a card flipping away.", catLayout),
        e(".clipped", ".clipped()", "Cuts off anything that spills outside the view's frame, including shadows.", catLayout),
        e(".hidden", ".hidden()", "Hides the view but keeps the space it reserves, so nothing else moves.", catLayout),
        e(".aspectRatio", ".aspectRatio(1, contentMode: .fit)", "Keeps a width-to-height ratio inside whatever space the view is offered.", catLayout),
        e(".ignoresSafeArea", ".ignoresSafeArea()", "Lets a view run under the notch, the home indicator or the keyboard.", catLayout),
        e(".safeAreaInset", ".safeAreaInset(edge: .bottom) { }", "Pins a bar to an edge and shrinks the content's safe area around it.", catLayout),
        e(".zIndex", ".zIndex(1)", "Decides which of several overlapping views is drawn on top inside a stack.", catLayout),

        // MARK: Shapes & effects
        e("Circle", "Circle()", "A circle that fills its frame; paint it with `.fill()`, trace it with `.strokeBorder()`.", catShapes),
        e("RoundedRectangle", "RoundedRectangle(cornerRadius: 16)", "A rectangle with rounded corners — the shape behind most cards.", catShapes),
        e("Capsule", "Capsule()", "A pill: a rounded rectangle whose radius is half its height.", catShapes),
        e(".clipShape", ".clipShape(.rect(cornerRadius: 20))", "Cuts the view to a shape. Corners, capsules and circles happen here.", catShapes),
        e(".mask", ".mask { Image(systemName: \"heart.fill\") }", "Another view's alpha decides where this one shows through, like a stencil.", catShapes),
        e(".overlay", ".overlay(alignment: .topTrailing) { }", "Draws a layer in front of the view, sized to it.", catShapes),
        e(".background", ".background(.thinMaterial)", "Draws a layer behind the view, sized to it.", catShapes),
        e(".border", ".border(.indigo, width: 2)", "A rectangular outline just inside the bounds. It never rounds the corners.", catShapes),
        e(".shadow", ".shadow(radius: 8, y: 6)", "A soft copy of the view's silhouette behind it. Cheap, convincing depth.", catShapes),
        e(".blur", ".blur(radius: 6)", "Softens everything in the view. Even a small radius makes a background sit back.", catShapes),
        e(".compositingGroup", ".compositingGroup()", "Flattens a stack first, so one opacity applies to the group rather than to each child.", catShapes),
        e(".redacted", ".redacted(reason: .placeholder)", "Replaces content with placeholder shapes while it loads, keeping the layout intact.", catShapes),
        e(".symbolRenderingMode", ".symbolRenderingMode(.hierarchical)", "How a multi-layer SF Symbol is inked: monochrome, hierarchical, palette or multicolour.", catShapes),

        // MARK: Colour & appearance
        e("Color", "Color.indigo", "A colour value. The semantic ones (`.primary`, `.secondary`, `.background`) adapt to dark mode.", catColour),
        e(".opacity", ".opacity(0.5)", "How see-through the view and all of its children are.", catColour),
        e(".brightness", ".brightness(0.2)", "Lightens or darkens the colours. A negative number sinks a view into the dark.", catColour),
        e(".saturation", ".saturation(0.4)", "Pulls colour out of a view. Zero leaves it completely grey.", catColour),
        e(".contrast", ".contrast(1.6)", "Increases the distance between light and dark; values above one crush the tones apart.", catColour),
        e(".grayscale", ".grayscale(0.8)", "Drains the colour towards grey, from none to all of it.", catColour),
        e(".hueRotation", ".hueRotation(.degrees(60))", "Rotates every hue around the colour wheel by an angle.", catColour),
        e(".colorMultiply", ".colorMultiply(.pink)", "Tints a view by multiplying each pixel with a colour, so white areas take the tint.", catColour),
        e(".colorInvert", ".colorInvert()", "Inverts every colour in the view, the way a photographic negative does.", catColour),
        e(".blendMode", ".blendMode(.multiply)", "Mixes the view's colours with what is already drawn under it.", catColour),
        e(".tint", ".tint(.orange)", "Sets the accent colour for the controls inside, without changing the app's tint.", catColour),
        e(".colorScheme", ".colorScheme(.dark)", "Sets light or dark for a subtree, so one card can preview the other mode.", catColour),

        // MARK: Lists & navigation
        e("List", "List { Text(\"Row\") }", "A scrolling, styled table. Rows group into Sections.", catNavigation),
        e("Section", "Section(\"Title\") { }", "Groups rows under a header, with an optional footer, inside a List or Form.", catNavigation),
        e("Form", "Form { TextField(\"Name\", text: $name) }", "A grouped container for settings and input, with the platform's own row styling.", catNavigation),
        e("ScrollView", "ScrollView(.vertical) { }", "Scrolls its content along one axis. Its content must have a size.", catNavigation),
        e("NavigationStack", "NavigationStack { }", "A stack of screens with a title bar, a back button and push animation.", catNavigation),
        e("NavigationLink", "NavigationLink(\"Detail\") { DetailView() }", "Pushes its destination onto the surrounding NavigationStack when tapped.", catNavigation),
        e("TabView", "TabView { View().tabItem { Label(\"Home\", systemImage: \"house\") } }", "Switches between a few top-level screens with a tab bar — or pages, with `.tabViewStyle`", catNavigation),
        e(".navigationTitle", ".navigationTitle(\"Profile\")", "The text shown in the navigation bar for this screen.", catNavigation),
        e(".navigationDestination", ".navigationDestination(for: Item.self) { item in }", "Maps a value pushed with NavigationLink to the screen that shows it.", catNavigation),
        e(".toolbar", ".toolbar { ToolbarItem(placement: .topBarTrailing) { } }", "Adds buttons to the bar around the screen, at any placement.", catNavigation),
        e(".sheet", ".sheet(isPresented: $showing) { SheetView() }", "Presents a new screen over the current one, bound to a Bool. Swipe down to dismiss.", catNavigation),
        e(".fullScreenCover", ".fullScreenCover(isPresented: $showing) { }", "Like a sheet, but covers the whole screen and needs an explicit dismiss.", catNavigation),
        e(".alert", ".alert(\"Delete?\", isPresented: $showing) { }", "Stops the flow to confirm something, with a button for each choice.", catNavigation),
        e(".confirmationDialog", ".confirmationDialog(\"Options\", isPresented: $showing) { }", "An action sheet of choices, typically with one destructive option at the top.", catNavigation),
        e(".searchable", ".searchable(text: $query)", "Adds a search field to a List or NavigationStack and keeps the query in your state.", catNavigation),
        e(".listRowInsets", ".listRowInsets(EdgeInsets())", "Changes or removes the padding around one list row.", catNavigation),
        e(".listRowBackground", ".listRowBackground(Color.clear)", "The background drawn behind one row of a List.", catNavigation),
        e(".swipeActions", ".swipeActions { Button(role: .destructive) { } }", "The actions revealed by swiping a list row, on either edge.", catNavigation),
        e(".onDelete", ".onDelete { items.remove(atOffsets: $0) }", "Gives a ForEach inside a List the swipe-to-delete gesture.", catNavigation),
        e(".onMove", ".onMove { items.move(fromOffsets: $0, toOffset: $1) }", "Gives a ForEach inside a List drag-to-reorder in edit mode.", catNavigation),
        e(".refreshable", ".refreshable { await reload() }", "Adds pull-down-to-refresh with an async closure.", catNavigation),

        // MARK: Interaction
        e(".onTapGesture", ".onTapGesture { }", "Runs a closure when the view is tapped, without looking like a button.", catInteraction),
        e(".onLongPressGesture", ".onLongPressGesture { }", "Runs a closure after a press is held — the gesture behind long-press menus.", catInteraction),
        e(".gesture", ".gesture(DragGesture().onChanged { })", "Attaches a custom gesture such as drag, magnification or rotation.", catInteraction),
        e(".simultaneousGesture", ".simultaneousGesture(TapGesture())", "Runs a gesture alongside the view's own instead of competing with it.", catInteraction),
        e(".allowsHitTesting", ".allowsHitTesting(false)", "Lets taps pass straight through to whatever is behind.", catInteraction),
        e(".disabled", ".disabled(true)", "Stops the view from responding at all, and dims it so people can see that.", catInteraction),
        e(".buttonStyle", ".buttonStyle(.borderedProminent)", "Changes how a button draws itself without changing what it does.", catInteraction),
        e(".labelStyle", ".labelStyle(.iconOnly)", "Decides whether a Label draws its icon, its title or both.", catInteraction),
        e(".contentShape", ".contentShape(Rectangle())", "Sets the tappable area, so the gaps in a stack still respond.", catInteraction),
        e(".contextMenu", ".contextMenu { Button(\"Copy\") { } }", "A menu revealed by a long press, with a preview of the view above it.", catInteraction),

        // MARK: State & data
        e("@State", "@State private var count = 0", "A value the view owns. Write to it and the view redraws.", catState),
        e("@Binding", "@Binding var rating: Int", "A two-way link to state someone else owns. The parent passes it with `$`.", catState),
        e("@StateObject", "@StateObject private var model = Model()", "An observable object the view owns for as long as it exists.", catState),
        e("@ObservedObject", "@ObservedObject var model: Model", "An observable object owned elsewhere that this view watches and redraws with.", catState),
        e("@EnvironmentObject", "@EnvironmentObject var store: Store", "An observable object passed down the hierarchy with `.environmentObject`.", catState),
        e("@Environment", "@Environment(\\.dismiss) private var dismiss", "Reads a value from the environment above the view.", catState),
        e("@Observable", "@Observable final class Model { }", "The modern observation macro: any view that reads a property updates when it changes.", catState),
        e("ForEach", "ForEach(items, id: \\.self) { item in }", "One view per element of a collection, kept in order by a stable id.", catState),
        e(".id", ".id(selectedDay)", "Changes a view's identity, so SwiftUI rebuilds it rather than updating it.", catState),
        e(".task", ".task { await load() }", "Runs async work when the view appears, and cancels it when it goes away.", catState),
        e(".onAppear", ".onAppear { }", "Runs a closure every time the view appears — the simplest place for one-off work.", catState),
        e(".onChange", ".onChange(of: value) { old, new in }", "Runs when a specific value changes, with the old and new values.", catState),
        e("@FocusState", "@FocusState private var focused: Bool", "Tracks, and moves, which field owns the keyboard focus.", catState),
        e(".environment", ".environment(\\.colorScheme, .dark)", "Passes a value down to every view below, without threading it through initialisers.", catState),

        // MARK: Animation
        e(".animation", ".animation(.snappy, value: count)", "Animates every change of the named value. Set the end state; SwiftUI does the rest.", catAnimation),
        e("withAnimation", "withAnimation(.snappy) { count += 1 }", "Animates one specific state change, which is often clearer than a modifier.", catAnimation),
        e(".transition", ".transition(.move(edge: .top))", "How a view enters and leaves when it is inserted or removed.", catAnimation),
        e(".contentTransition", ".contentTransition(.numericText())", "Animates the contents changing in place, such as a number rolling to its new value.", catAnimation),
        e(".symbolEffect", ".symbolEffect(.bounce, value: taps)", "Gives an SF Symbol a discrete animation — a bounce, a pulse, a wiggle.", catAnimation),
        e(".matchedGeometryEffect", ".matchedGeometryEffect(id: \"card\", in: namespace)", "Morphs one view into another between two places in the hierarchy.", catAnimation),
        e(".phaseAnimator", ".phaseAnimator([false, true]) { view, phase in }", "Moves a view through a list of phases on a loop, without timers.", catAnimation),
        e(".transaction", ".transaction { $0.animation = nil }", "Edits the animation of a whole change, including everything inside it.", catAnimation),

        // MARK: Accessibility & system
        e(".accessibilityLabel", ".accessibilityLabel(\"Add to favourites\")", "What VoiceOver reads for the view — essential when it is only an icon.", catSystem),
        e(".accessibilityHint", ".accessibilityHint(\"Opens the settings\")", "The sentence VoiceOver reads after the label, describing what happens.", catSystem),
        e(".accessibilityValue", ".accessibilityValue(\"\\(level)%\")", "The current value of a control, such as a slider's position.", catSystem),
        e(".accessibilityHidden", ".accessibilityHidden(true)", "Removes decorative views from VoiceOver so the screen reads cleanly.", catSystem),
        e(".dynamicTypeSize", ".dynamicTypeSize(.xSmall)", "Sets or limits the type-size range for a subtree, so text cannot outgrow its layout.", catSystem),
        e(".controlSize", ".controlSize(.large)", "The size of the controls inside: small, regular, large or extra large.", catSystem),
        e(".preferredColorScheme", ".preferredColorScheme(.dark)", "Asks the whole app for light or dark, ignoring the system setting.", catSystem),
        e(".statusBarHidden", ".statusBarHidden(true)", "Hides the status bar, for a full-screen canvas or game.", catSystem),

        // MARK: iOS 26 & newer
        e(".glassEffect", ".glassEffect(.regular, in: .capsule)", "Wraps a view in Liquid Glass, the iOS 26 material that lenses whatever sits behind it.", catModern),
        e("GlassEffectContainer", "GlassEffectContainer(spacing: 20) { }", "Groups glass views so they can merge and flow into one another as they move.", catModern),
        e(".buttonStyle(.glass)", "Button(\"Save\") { }.buttonStyle(.glass)", "The standard glass button on iOS 26: no fill of its own, just the material.", catModern),
        e(".buttonStyle(.glassProminent)", "Button(\"Save\") { }.buttonStyle(.glassProminent)", "The tinted glass button for the one action that matters most on a screen.", catModern),
        e(".tabBarMinimizeBehavior", ".tabBarMinimizeBehavior(.onScrollDown)", "Lets the tab bar slide away as you scroll down, and return on the way up.", catModern),
        e("WebView", "WebView(url: URL(string: \"https://apple.com\")!)", "SwiftUI's own web view, new in iOS 26, with loading and navigation built in.", catModern),
        e("@Animatable", "@Animatable struct Arc: Shape { var progress: Double }", "The macro writes a custom shape's animatable data, so it interpolates when its values change.", catModern),
        e("@Entry", "@Entry var accent: Color = .indigo", "Declares a custom environment value in one line, with its type and its default.", catModern),
        e(".symbolEffect", "Image(systemName: \"star.fill\")\n    .symbolEffect(.bounce, value: taps)", "Animates the symbol itself — bounce, pulse, rotate, breathe — when a value changes.", catModern),
        e(".contentTransition(.numericText())", "Text(\"\\(count)\")\n    .contentTransition(.numericText())", "Rolls the digits to their new value instead of swapping the text.", catModern),
        e("KeyframeAnimator", "KeyframeAnimator(initialValue: false) { }", "Describes a multi-step animation as key frames, each with its own timing.", catModern),
        e(".scrollTargetBehavior", ".scrollTargetBehavior(.viewAligned)", "Makes a scroll view stop with its children lined up rather than wherever the finger left it.", catModern),
        e(".scrollPosition", ".scrollPosition(id: $visibleID)", "Binds the scroll position to a value, so you can read it and drive it.", catModern),
        e(".containerRelativeFrame", ".containerRelativeFrame(.horizontal, count: 3, spacing: 8)", "Sizes a view as a fraction of the scroll or window it sits in, with no GeometryReader.", catModern),
        e("ContentUnavailableView", "ContentUnavailableView(\"No results\", systemImage: \"magnifyingglass\")", "The system's empty state: a symbol, a title and a short explanation, already styled.", catModern),
        e(".onChange(of:initial:)", ".onChange(of: query, initial: true) { _, new in }", "Runs with the starting value as well as on every later change.", catModern),
        e(".sensoryFeedback", ".sensoryFeedback(.impact, trigger: taps)", "Plays a haptic when a value changes, without reaching for UIKit.", catModern),
        e(".scrollTransition", ".scrollTransition { content, phase in }", "Gives views a transition that follows the scroll as they enter and leave.", catModern),
        e("MeshGradient", "MeshGradient(width: 3, height: 3, points: …, colors: …)", "A fluid, multi-point gradient introduced in iOS 18 — colour that bends around control points.", catModern),
        e("@Observable", "@Observable final class Model { }", "Marks a class so every view that reads its properties redraws when they change.", catModern),
        e(".presentationDetents", ".presentationDetents([.medium, .large])", "Gives a sheet two resting heights, so it opens half way and can be pulled up.", catModern),
        e(".scrollBounceBehavior", ".scrollBounceBehavior(.basedOnSize)", "Turns the bounce off when the content already fits, and keeps it when it does not.", catModern),
        e(".scrollEdgeEffectStyle", ".scrollEdgeEffectStyle(.soft, for: .top)", "Picks how the content fades under a bar at the top or bottom edge.", catModern),

        // MARK: Advanced SwiftUI
        e("Layout", "struct Flow: Layout { }", "A custom container: it receives the proposed size and the subviews, and decides where each one sits.", catAdvanced),
        e("sizeThatFits", "func sizeThatFits(proposal:subviews:cache:) -> CGSize", "The Layout method that answers how big the container wants to be for its children.", catAdvanced),
        e("placeSubviews", "func placeSubviews(in:proposal:subviews:cache:)", "The Layout method that hands every child a position inside the bounds it was given.", catAdvanced),
        e("PreferenceKey", "struct HeightKey: PreferenceKey { }", "A value that flows up the view tree, the reverse of the environment.", catAdvanced),
        e(".onPreferenceChange", ".onPreferenceChange(HeightKey.self) { height = $0 }", "Runs when a preference collected from the children changes — how a parent measures its content.", catAdvanced),
        e("AlignmentGuide", ".alignmentGuide(.leading) { $0[.trailing] }", "Moves where a view sits against a stack's alignment line, without changing its frame.", catAdvanced),
        e("Canvas", "Canvas { context, size in }", "Draws paths with a GraphicsContext instead of building a view for every shape.", catAdvanced),
        e("TimelineView", "TimelineView(.animation) { context in }", "Rebuilds its content on a schedule, so a drawing or a clock can animate itself.", catAdvanced),
        e("matchedGeometryEffect", ".matchedGeometryEffect(id: \"card\", in: namespace)", "Morphs one view into another that shares its id inside the same namespace.", catAdvanced),
        e("@Namespace", "@Namespace private var namespace", "The shared identity space that matched geometry needs to pair two views.", catAdvanced),
        e("ShareLink", "ShareLink(item: url)", "The system share sheet, built in — hand it a URL, a string or any Transferable value.", catAdvanced),
        e("ColorPicker", "ColorPicker(\"Accent\", selection: $color)", "A native colour well that opens the system picker and binds the chosen colour.", catAdvanced),
        e("Gauge", "Gauge(value: 0.6, in: 0...1) { }", "A dial for a value inside a range; `.gaugeStyle` picks a circular, bar or accessory look.", catAdvanced),
        e("Table", "Table(rows) { TableColumn(\"Name\") { $0.name } }", "A multi-column list with sortable headers, for tablet and Mac-sized layouts.", catAdvanced),
        e("OutlineGroup", "OutlineGroup(items, children: \\.children) { item in }", "Draws a tree as a collapsible list, expanding each level from its children key path.", catAdvanced),
        e("DisclosureGroup", "DisclosureGroup(\"Details\") { }", "A section you open and close in place, with a chevron and a summary row.", catAdvanced),
        e("Charts", "Chart(data) { BarMark(x: .value(\"Day\", day), y: .value(\"Count\", count)) }", "Swift Charts: declare marks and get a full, interactive chart, from the Charts framework.", catAdvanced),
        e("SwiftData", "@Model final class Item { }", "Apple's persistence layer: annotate a class and query it with `@Query` in a view.", catAdvanced),
        e("RealityView", "RealityView { content in }", "Hosts RealityKit 3D content inside SwiftUI, updated from your own state.", catAdvanced)
    ]
}

struct GlossaryGroup: Identifiable {
    let id: String
    let entries: [GlossaryEntry]
}

struct GlossaryView: View {
    @EnvironmentObject private var progress: ProgressStore

    @State private var query = ""
    @State private var expandedID: UUID?
    @State private var showsFavourites = false

    private var filtered: [GlossaryEntry] {
        var entries = Glossary.entries

        if showsFavourites {
            entries = entries.filter { progress.isStarred($0.name) }
        }

        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return entries }
        return entries.filter { entry in
            entry.name.localizedCaseInsensitiveContains(trimmed)
                || entry.signature.localizedCaseInsensitiveContains(trimmed)
                || entry.note.localizedCaseInsensitiveContains(trimmed)
        }
    }

    private var grouped: [GlossaryGroup] {
        Glossary.categories.compactMap { category in
            let items = filtered.filter { $0.category == category }
            return items.isEmpty ? nil : GlossaryGroup(id: category, entries: items)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(grouped) { group in
                    Section {
                        ForEach(group.entries) { entry in
                            VStack(alignment: .leading, spacing: 10) {
                                HStack(alignment: .top, spacing: 6) {
                                    Button {
                                        toggle(entry)
                                    } label: {
                                        row(entry)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                    }
                                    .buttonStyle(.plain)
                                    .accessibilityLabel(entry.name)
                                    .accessibilityHint(
                                        expandedID == entry.id
                                            ? "Hides the live example"
                                            : "Shows the live example"
                                    )

                                    starButton(entry)

                                    Button {
                                        toggle(entry)
                                    } label: {
                                        Image(systemName: expandedID == entry.id ? "chevron.down" : "chevron.right")
                                            .font(.caption.weight(.semibold))
                                            .foregroundStyle(
                                                expandedID == entry.id
                                                    ? Theme.accent
                                                    : Color(uiColor: .tertiaryLabel)
                                            )
                                            .frame(width: 22, height: 30)
                                            .contentShape(Rectangle())
                                    }
                                    .buttonStyle(.plain)
                                    .accessibilityHidden(true)
                                }
                                .padding(.vertical, 4)

                                if expandedID == entry.id {
                                    GlossaryInlineCard(entry: entry)
                                        .transition(.opacity.combined(with: .move(edge: .top)))
                                }
                            }
                            .listRowBackground(Color(uiColor: .secondarySystemGroupedBackground))
                        }
                    } header: {
                        Text(group.id)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("Cheat sheet")
            .searchable(text: $query, prompt: "Search \(Glossary.entries.count) entries")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        FlashCardsView()
                    } label: {
                        Image(systemName: "rectangle.stack")
                    }
                    .accessibilityLabel("Flash cards")
                }
            }
            .safeAreaInset(edge: .top) {
                filterBar
            }
            .overlay {
                if grouped.isEmpty {
                    if showsFavourites {
                        ContentUnavailableView(
                            "No favourites yet",
                            systemImage: "star",
                            description: Text("Tap the star beside an entry to keep it here.")
                        )
                    } else {
                        ContentUnavailableView(
                            "Nothing found",
                            systemImage: "magnifyingglass",
                            description: Text("Try \"stack\", \"shadow\" or \"@State\".")
                        )
                    }
                }
            }
        }
    }

    private var filterBar: some View {
        HStack(spacing: 8) {
            filterChip(title: "All", isOn: !showsFavourites) {
                withAnimation(.snappy) { showsFavourites = false }
            }

            filterChip(
                title: "Favourites",
                count: Glossary.entries.filter { progress.isStarred($0.name) }.count,
                isOn: showsFavourites
            ) {
                withAnimation(.snappy) { showsFavourites = true }
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(.bar)
    }

    private func filterChip(
        title: String,
        count: Int? = nil,
        isOn: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 5) {
                if title == "Favourites" {
                    Image(systemName: "star.fill")
                        .font(.system(size: 10, weight: .semibold))
                }

                Text(title)
                    .font(.caption.weight(.semibold))

                if let count, count > 0 {
                    Text("\(count)")
                        .font(.caption2.weight(.semibold).monospacedDigit())
                        .opacity(0.8)
                }
            }
            .foregroundStyle(isOn ? Color.white : Theme.accent)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(isOn ? Theme.accent : Theme.accent.opacity(0.10), in: .capsule)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isOn ? [.isSelected] : [])
    }

    private func starButton(_ entry: GlossaryEntry) -> some View {
        let starred = progress.isStarred(entry.name)

        return Button {
            withAnimation(.snappy) { progress.toggleStar(entry.name) }
        } label: {
            Image(systemName: starred ? "star.fill" : "star")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(starred ? Theme.accent : Color(uiColor: .tertiaryLabel))
                .frame(width: 30, height: 30)
                .contentShape(.circle)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(starred ? "Remove \(entry.name) from favourites" : "Star \(entry.name)")
    }

    private func toggle(_ entry: GlossaryEntry) {
        withAnimation(.snappy) {
            expandedID = expandedID == entry.id ? nil : entry.id
        }
    }

    private func row(_ entry: GlossaryEntry) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(entry.name)
                .font(.subheadline.weight(.semibold))

            Text(entry.signature)
                .font(.system(size: 12, design: .monospaced))
                .foregroundStyle(Theme.accent)

            Text(entry.note)
                .font(.caption)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .contentShape(Rectangle())
    }
}

/// The live card that opens in place when a cheat sheet row is touched.
struct GlossaryInlineCard: View {
    let entry: GlossaryEntry

    private let demo: GlossaryDemo?

    @State private var values: DemoValues

    init(entry: GlossaryEntry) {
        self.entry = entry

        let resolved = GlossaryLibrary.demo(for: entry.name)
        self.demo = resolved
        _values = State(initialValue: resolved?.initial ?? DemoValues())
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let demo {
                PreviewCanvas(height: 220) {
                    demo.view(values)
                }
                .animation(.snappy, value: values)

                if !demo.params.isEmpty {
                    ParameterControls(values: $values, params: demo.params)
                }
            } else {
                Text("No live example for this entry yet.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Text(LocalizedStringKey(entry.note))
                .font(.caption)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            NavigationLink {
                GlossaryDetailView(entry: entry)
            } label: {
                HStack(spacing: 8) {
                    Text("Full reference")
                        .font(.subheadline.weight(.semibold))

                    Spacer(minLength: 0)

                    Image(systemName: "arrow.right")
                        .font(.subheadline.weight(.bold))
                }
                .foregroundStyle(Theme.accent)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(Theme.accent.opacity(0.10), in: .rect(cornerRadius: 12))
            }
            .buttonStyle(.plain)
        }
        .padding(12)
        .background(Color(uiColor: .secondarySystemBackground), in: .rect(cornerRadius: 18))
    }
}

#Preview {
    GlossaryView()
        .environmentObject(ProgressStore())
}
