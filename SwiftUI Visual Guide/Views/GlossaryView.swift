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
    static let catInput = "Text input"
    static let catLayout = "Layout"
    static let catShapes = "Shapes & effects"
    static let catColour = "Colour & appearance"
    static let catStyles = "Styles"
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
        catInput,
        catLayout,
        catShapes,
        catColour,
        catStyles,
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
        e("Label", "Label(\"Favourite\", systemImage: \"heart.fill\")", "An icon and a title as one view. `.labelStyle` decides which of the two shows — try the Style control.", catViews),
        e("Image", "Image(systemName: \"star.fill\")", "An SF Symbol or an asset from the catalog. Symbols take their size from `.font()`.", catViews),
        e("Button", "Button(\"Tap\") { }", "A tappable view with an action closure. Its label can be any view you like.", catViews),
        e("Toggle", "Toggle(\"On\", isOn: $on)", "A switch bound to a Bool, with the label reading as its title.", catViews),
        e("Slider", "Slider(value: $level, in: 0...1)", "A draggable number between two bounds. Ideal for live tweaking.", catViews),
        e("Stepper", "Stepper(\"Guests: \\(count)\", value: $count, in: 0...10)", "Plus and minus buttons for a small integer, with the value shown in the label.", catViews),
        e("TextField", "TextField(\"Name\", text: $name)", "One line of editable text. The placeholder shows while it is empty.", catViews),
        e("SecureField", "SecureField(\"Password\", text: $secret)", "Like a TextField, but every character is masked as it is typed.", catViews),
        e("TextEditor", "TextEditor(text: $notes)", "A multi-line editor that fills the space it is given — good for notes, not for one line.", catViews),
        e("Picker", "Picker(\"Pick\", selection: $choice) { }", "One choice out of a set. `.pickerStyle` switches between a menu, a wheel and segments.", catViews),
        e(".tag", "Text(\"Serif\").tag(Design.serif)", "Gives a view the value a Picker or List uses to know which choice it is. Without it selection cannot match.", catViews),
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
        e(".gridCellColumns", ".gridCellColumns(2)", "Lets one cell in a Grid span several columns, the way a header spans a table.", "catLayout"),
        e(".gridCellAnchor", ".gridCellAnchor(.bottomTrailing)", "Pins a Grid cell to a corner of its cell instead of the row's alignment.", "catLayout"),
        e(".gridCellUnsizedAxes", ".gridCellUnsizedAxes(.horizontal)", "Stops a cell from stretching the whole Grid when its content is wider than the others.", "catLayout"),
        e(".gridColumnAlignment", ".gridColumnAlignment(.trailing)", "Sets the alignment of one column, overriding the Grid's own.", "catLayout"),
        e("ViewThatFits", "ViewThatFits { Wide(); Narrow() }", "Shows the first child that fits the space, so one screen works on every width.", catLayout),
        e("GeometryReader", "GeometryReader { proxy in }", "Hands a view its proposed size. Powerful, and easy to overuse.", catLayout),
        e("Spacer", "Spacer()", "Eats the free space in a stack to push views apart.", catLayout),
        e(".padding", ".padding(16)", "Space inside the view's own bounds, on every side by default.", catLayout),
        e(".frame", ".frame(width: 200, height: 120)", "A fixed size — or `.frame(maxWidth: .infinity)` to fill the parent.", catLayout),
        e(".frame(maxWidth:)", ".frame(maxWidth: .infinity)", "The growing form of `.frame`: it takes as much space as the parent offers rather than a fixed number.", catLayout),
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
        e(".cornerRadius", "RoundedRectangle(cornerRadius: 20)", "The old way to round a view's corners. `.clipShape(.rect(cornerRadius:))` replaced it and works on any view.", "catShapes"),
        e(".resizable", "Image(systemName: \"photo.artframe\").resizable()", "Lets an image be drawn at any size. Without it a symbol or a photo keeps its own size whatever frame you give it.", catShapes),
        e(".scaledToFit", "image.resizable().scaledToFit()", "Scales the image until it fits inside the frame, leaving empty space on the shorter side instead of cropping.", catShapes),
        e(".scaledToFill", "image.resizable().scaledToFill()", "Scales the image until it covers the frame, overflowing on the longer side — clip it or it spills.", catShapes),
        e(".mask", ".mask { Image(systemName: \"heart.fill\") }", "Another view's alpha decides where this one shows through, like a stencil.", catShapes),
        e(".overlay", ".overlay(alignment: .topTrailing) { }", "Draws a layer in front of the view, sized to it.", catShapes),
        e(".background", ".background(.thinMaterial)", "Draws a layer behind the view, sized to it.", catShapes),
        e(".border", ".border(.indigo, width: 2)", "A rectangular outline just inside the bounds. It never rounds the corners.", catShapes),
        e(".shadow", ".shadow(radius: 8, y: 6)", "A soft copy of the view's silhouette behind it. Cheap, convincing depth.", catShapes),
        e(".blur", ".blur(radius: 6)", "Softens everything in the view. Even a small radius makes a background sit back.", catShapes),
        e(".compositingGroup", ".compositingGroup()", "Flattens a stack first, so one opacity applies to the group rather than to each child.", catShapes),
        e(".redacted", ".redacted(reason: .placeholder)", "Replaces content with placeholder shapes while it loads, keeping the layout intact.", catShapes),
        e(".unredacted", "content.unredacted()", "Undoes `.redacted`, so one real value can show inside placeholder content.", "catShapes"),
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
        e(".accentColor", ".accentColor(.orange)", "The older name for the accent colour. `.tint` replaced it and takes precedence over it.", catColour),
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
        e(".buttonRepeatBehavior", ".buttonRepeatBehavior(.enabled)", "Lets a button fire again and again while it is held down.", "catInteraction"),
        e(".controlGroup", "ControlGroup { Button(\"Bold\") { } }", "Draws related buttons as one segmented cluster, the way a formatter bar does.", "catStyles"),
        e(".buttonBorderShape", ".buttonBorderShape(.capsule)", "Decides the outline a bordered, prominent or glass button takes: rounded, capsule or a radius of your own.", catInteraction),
        e(".labelStyle", ".labelStyle(.iconOnly)", "Decides whether a Label draws its icon, its title or both.", catInteraction),
        e(".labelsHidden", "Toggle(\"On\", isOn: $on).labelsHidden()", "Draws a control without its label, while VoiceOver still reads the label aloud.", catStyles),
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
        e(".equatable", "Row(count: count).equatable()", "Tells SwiftUI a view is unchanged when its `==` says so, skipping needless redraws.", "catState"),
        e("ForEach", "ForEach(items, id: \\.self) { item in }", "One view per element of a collection, kept in order by a stable id.", catState),
        e(".id", ".id(selectedDay)", "Changes a view's identity, so SwiftUI rebuilds it rather than updating it.", catState),
        e(".task", ".task { await load() }", "Runs async work when the view appears, and cancels it when it goes away.", catState),
        e(".onAppear", ".onAppear { }", "Runs a closure every time the view appears — the simplest place for one-off work.", catState),
        e(".onChange", ".onChange(of: value) { old, new in }", "Runs when a specific value changes, with the old and new values.", catState),
        e("@FocusState", "@FocusState private var focused: Bool", "Tracks, and moves, which field owns the keyboard focus.", catState),
        e(".environment", ".environment(\\.colorScheme, .dark)", "Passes a value down to every view below, without threading it through initialisers.", catState),
        e(".transformEnvironment", ".transformEnvironment(\\.layoutDirection) { $0 = .rightToLeft }", "Reads an environment value and changes it on the way down, so a subtree can be flipped.", "catState"),

        // MARK: Animation
        e(".animation", ".animation(.snappy, value: count)", "Animates every change of the named value. Set the end state; SwiftUI does the rest.", catAnimation),
        e(".spring", ".spring(response: 0.45, dampingFraction: 0.55)", "A spring animation: response is how long it takes, damping how quickly it settles.", "catAnimation"),
        e("withAnimation", "withAnimation(.snappy) { count += 1 }", "Animates one specific state change, which is often clearer than a modifier.", catAnimation),
        e(".transition", ".transition(.move(edge: .top))", "How a view enters and leaves when it is inserted or removed.", catAnimation),
        e(".contentTransition", ".contentTransition(.numericText())", "Animates the contents changing in place, such as a number rolling to its new value.", catAnimation),
        e(".symbolEffect", ".symbolEffect(.bounce, value: taps)", "Gives an SF Symbol a discrete animation — a bounce, a pulse, a wiggle.", catAnimation),
        e(".symbolEffectsRemoved", ".symbolEffectsRemoved(true)", "Turns off every symbol effect inside a view at once, for readers who asked for less motion.", "catAnimation"),
        e(".matchedGeometryEffect", ".matchedGeometryEffect(id: \"card\", in: namespace)", "Morphs one view into another between two places in the hierarchy.", catAnimation),
        e(".phaseAnimator", ".phaseAnimator([false, true]) { view, phase in }", "Moves a view through a list of phases on a loop, without timers.", catAnimation),
        e(".transaction", ".transaction { $0.animation = nil }", "Edits the animation of a whole change, including everything inside it.", catAnimation),

        // MARK: Accessibility & system
        e(".accessibilityLabel", ".accessibilityLabel(\"Add to favourites\")", "What VoiceOver reads for the view — essential when it is only an icon.", catSystem),
        e(".accessibilityHint", ".accessibilityHint(\"Opens the settings\")", "The sentence VoiceOver reads after the label, describing what happens.", catSystem),
        e(".accessibilityValue", ".accessibilityValue(\"\\(level)%\")", "The current value of a control, such as a slider's position.", catSystem),
        e(".accessibilityHidden", ".accessibilityHidden(true)", "Removes decorative views from VoiceOver so the screen reads cleanly.", catSystem),
        e(".dynamicTypeSize", ".dynamicTypeSize(.xSmall)", "Sets or limits the type-size range for a subtree, so text cannot outgrow its layout.", catSystem),
        e(".textScale", ".textScale(.secondary)", "Shrinks or enlarges text without changing its style, for the quieter lines of a card.", "catText"),
        e(".controlSize", ".controlSize(.large)", "The size of the controls inside: small, regular, large or extra large.", catSystem),
        e(".preferredColorScheme", ".preferredColorScheme(.dark)", "Asks the whole app for light or dark, ignoring the system setting.", catSystem),
        e(".statusBarHidden", ".statusBarHidden(true)", "Hides the status bar, for a full-screen canvas or game.", catSystem),
        e(".persistentSystemOverlays", ".persistentSystemOverlays(.hidden)", "Hides the home indicator and other system overlays over your content.", "catSystem"),
        e(".privacySensitive", ".privacySensitive()", "Blurs the view in screen recordings and app-switcher snapshots, keeping a balance out of sight. Nothing changes on screen while you look at it, so there is no live tile.", catSystem),

        // MARK: iOS 26 & newer
        e(".glassEffect", ".glassEffect(.regular, in: .capsule)", "Wraps a view in Liquid Glass, the iOS 26 material that lenses whatever sits behind it.", catModern),
        e("GlassEffectContainer", "GlassEffectContainer(spacing: 20) { }", "Groups glass views so they can merge and flow into one another as they move.", catModern),
        e(".buttonStyle(.glass)", "Button(\"Save\") { }.buttonStyle(.glass)", "The standard glass button on iOS 26: no fill of its own, just the material.", catModern),
        e(".buttonStyle(.glassProminent)", "Button(\"Save\") { }.buttonStyle(.glassProminent)", "The tinted glass button for the one action that matters most on a screen.", catModern),
        e(".tabBarMinimizeBehavior", ".tabBarMinimizeBehavior(.onScrollDown)", "Lets the tab bar slide away as you scroll down, and return on the way up.", catModern),
        e("WebView", "WebView(url: URL(string: \"https://apple.com\")!)", "SwiftUI's own web view, new in iOS 26, with loading and navigation built in. It needs a page to load, so it has no tile here.", catModern),
        e("@Animatable", "@Animatable struct Arc: Shape { var progress: Double }", "The macro writes a custom shape's animatable data, so it interpolates when its values change.", catModern),
        e("@Entry", "@Entry var accent: Color = .indigo", "Declares a custom environment value in one line, with its type and its default.", catModern),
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
        e(".presentationDetents", ".presentationDetents([.medium, .large])", "Gives a sheet two resting heights, so it opens half way and can be pulled up.", catModern),
        e(".scrollBounceBehavior", ".scrollBounceBehavior(.basedOnSize)", "Turns the bounce off when the content already fits, and keeps it when it does not.", catModern),
        e(".scrollEdgeEffectStyle", ".scrollEdgeEffectStyle(.soft, for: .top)", "Picks how the content fades under a bar at the top or bottom edge.", catModern),
        e(".keyframeAnimator", ".keyframeAnimator(initialValue: 0) { value in } keyframes: { value in }", "The modifier form of KeyframeAnimator: describe a multi-step animation as timed key frames.", catModern),
        e(".navigationTransition", ".navigationTransition(.zoom(sourceID: id, in: namespace))", "Gives a pushed screen its transition — the iOS 26 zoom grows it out of the view you tapped.", catModern),
        e(".matchedTransitionSource", ".matchedTransitionSource(id: id, in: namespace)", "Tags the view a push zooms out of, so both share one shape during the transition.", catModern),

        // MARK: Advanced SwiftUI
        e("Layout", "struct Flow: Layout { }", "A custom container: it receives the proposed size and the subviews, and decides where each one sits.", catAdvanced),
        e("sizeThatFits", "func sizeThatFits(proposal:subviews:cache:) -> CGSize", "The Layout method that answers how big the container wants to be for its children.", catAdvanced),
        e("placeSubviews", "func placeSubviews(in:proposal:subviews:cache:)", "The Layout method that hands every child a position inside the bounds it was given.", catAdvanced),
        e("PreferenceKey", "struct HeightKey: PreferenceKey { }", "A value that flows up the view tree, the reverse of the environment.", catAdvanced),
        e(".onPreferenceChange", ".onPreferenceChange(HeightKey.self) { height = $0 }", "Runs when a preference collected from the children changes — how a parent measures its content.", catAdvanced),
        e(".preference", ".preference(key: WidthKey.self, value: 24)", "Sends a value up the view tree to whoever reads that key — how a child reports to its parent.", "catState"),
        e("AlignmentGuide", ".alignmentGuide(.leading) { $0[.trailing] }", "Moves where a view sits against a stack's alignment line, without changing its frame.", catAdvanced),
        e("Canvas", "Canvas { context, size in }", "Draws paths with a GraphicsContext instead of building a view for every shape.", catAdvanced),
        e("TimelineView", "TimelineView(.animation) { context in }", "Rebuilds its content on a schedule, so a drawing or a clock can animate itself.", catAdvanced),
        e("@Namespace", "@Namespace private var namespace", "The shared identity space that matched geometry needs to pair two views.", catAdvanced),
        e("ShareLink", "ShareLink(item: url)", "The system share sheet, built in — hand it a URL, a string or any Transferable value.", catAdvanced),
        e("ColorPicker", "ColorPicker(\"Accent\", selection: $color)", "A native colour well that opens the system picker and binds the chosen colour.", catAdvanced),
        e("Gauge", "Gauge(value: 0.6, in: 0...1) { }", "A dial for a value inside a range; `.gaugeStyle` picks a circular, bar or accessory look.", catAdvanced),
        e("Table", "Table(rows) { TableColumn(\"Name\") { $0.name } }", "A multi-column list with sortable headers, for tablet and Mac-sized layouts.", catAdvanced),
        e("OutlineGroup", "OutlineGroup(items, children: \\.children) { item in }", "Draws a tree as a collapsible list, expanding each level from its children key path.", catAdvanced),
        e("DisclosureGroup", "DisclosureGroup(\"Details\") { }", "A section you open and close in place, with a chevron and a summary row.", catAdvanced),
        e("Charts", "Chart(data) { BarMark(x: .value(\"Day\", day), y: .value(\"Count\", count)) }", "Swift Charts: declare marks and get a full, interactive chart, from the Charts framework.", catAdvanced),
        e("SwiftData", "@Model final class Item { }", "Apple's persistence layer: annotate a class with `@Model` and query it with `@Query`. It needs a model container, which a tile cannot supply.", catAdvanced),
        e("RealityView", "RealityView { content in }", "Hosts RealityKit 3D content inside SwiftUI, updated from your own state. It needs a 3D scene, so the card shows the shape of the call.", catAdvanced),

        // MARK: More views
        e("Rectangle", "Rectangle()", "The plain shape: fill it, stroke it, or use it to cover a whole screen.", catViews),
        e("Ellipse", "Ellipse()", "An oval that fills the space it is given — a circle when the space is square.", catViews),
        e("UnevenRoundedRectangle", "UnevenRoundedRectangle(topLeadingRadius: 24, bottomLeadingRadius: 4)", "Rounds some corners more than others, for bubbles and shaped cards.", catShapes),
        e("AsyncImage", "AsyncImage(url: url) { image in image }", "Loads a picture from a URL and shows it when it arrives, with a placeholder in between.", catViews),
        e("Group", "Group { Text(\"One\"); Text(\"Two\") }", "Bundles views so a modifier or a slot can apply to all of them at once.", catViews),
        e("ScrollViewReader", "ScrollViewReader { proxy in }", "Hands you a proxy so code can scroll the reader to a particular child by id.", catLayout),
        e("PasteButton", "PasteButton(payloadType: String.self) { strings in }", "The system paste control: it handles the permission prompt for you and hands over the content.", catViews),

        // MARK: Text input
        e(".autocorrectionDisabled", ".autocorrectionDisabled()", "Turns the keyboard's autocorrect off for a field, which names, codes and symbols usually want.", catInput),
        e(".textInputAutocapitalization", ".textInputAutocapitalization(.never)", "Decides whether the keyboard capitalises words, sentences, every character or nothing.", catInput),
        e(".keyboardType", ".keyboardType(.emailAddress)", "Picks the keyboard layout: email, number pad, URL, phone and so on.", catInput),
        e(".focused", "TextField(\"Name\", text: $name).focused($typing)", "Binds a control to a `@FocusState`, so you can send the keyboard to it or take it away.", "catInput"),
        e(".focusEffectDisabled", ".focusEffectDisabled()", "Turns off the glow the system draws around a focused view, keeping the focus itself.", "catInteraction"),
        e(".submitLabel", ".submitLabel(.done)", "The words on the keyboard's return key — search, done, next, go.", catInput),
        e(".scrollDismissesKeyboard", ".scrollDismissesKeyboard(.immediately)", "Decides whether scrolling puts the keyboard away, and how soon.", "catInput"),
        e(".textContentType", ".textContentType(.emailAddress)", "Tells iOS what a field holds so it can offer autofill for emails, addresses and passwords.", catInput),
        e(".textSelection", ".textSelection(.enabled)", "Lets people select and copy text that is only being displayed.", catInput),
        e(".onSubmit", ".onSubmit { save() }", "Runs when the return key is pressed, so a field can act without a separate button.", catInput),
        e(".searchSuggestions", ".searchSuggestions { Text(\"SwiftUI\") }", "Renders suggestion rows under a search field as the query is typed.", catInput),
        e(".searchScopes", ".searchScopes($scope) { Text(\"All\").tag(Scope.all) }", "Adds scope buttons to a search bar so a query can be narrowed to one area.", catInput),

        // MARK: More text & typography
        e(".fontWidth", ".fontWidth(.expanded)", "Narrows or widens the glyphs themselves, independent of weight and size.", catText),
        e(".baselineOffset", ".baselineOffset(6)", "Lifts or drops text from its baseline, for superscripts and playful layouts.", catText),
        e(".allowsTightening", ".allowsTightening(true)", "Lets SwiftUI squeeze the spacing between letters a little to fit a line.", catText),
        e(".monospaced", ".monospaced()", "Switches the current font to a monospaced cut, where every character has the same width.", catText),
        e(".flipsForRightToLeftLayoutDirection", ".flipsForRightToLeftLayoutDirection(true)", "Mirrors a view when the layout runs right to left, so arrows and chevrons point the right way.", catText),
        e(".lineLimit(reservesSpace:)", ".lineLimit(2, reservesSpace: true)", "Holds the height of two lines even when the text is shorter, so layouts stop jumping.", catText),
        e(".textRenderer", ".textRenderer(MyRenderer())", "Intercepts how text is drawn, so a custom renderer can animate or distort each run.", catText),

        // MARK: More layout
        e(".frame(minIdealMax)", ".frame(minWidth: 100, idealWidth: 200, maxWidth: .infinity)", "The full frame: a floor, a preferred size and a ceiling, on either axis.", catLayout),
        e(".padding(edges)", ".padding(.horizontal, 20)", "Pads only the edges you name, which is how most real screens space their content.", catLayout),
        e(".contentMargins", ".contentMargins(.horizontal, 20, for: .scrollContent)", "Insets a scroll view's content inside its own bounds, instead of padding each child.", catLayout),
        e(".safeAreaPadding", ".safeAreaPadding(.horizontal, 20)", "Pads a view away from the safe area while keeping the background edge to edge.", catLayout),
        e(".scenePadding", ".scenePadding(.horizontal)", "Uses the window's own margin instead of a fixed number, so content lines up with the system's.", catLayout),
        e(".containerBackground", ".containerBackground(for: .widget) { Color.indigo }", "Fills the background a container expects — a widget's rounded surface, for one — behind its content.", catLayout),
        e(".scrollIndicators", ".scrollIndicators(.hidden)", "Shows or hides a scroll view's scroll bars, per axis if you like.", catLayout),
        e(".scrollClipDisabled", ".scrollClipDisabled()", "Lets shadows and badges spill outside the scroll view instead of being cut off at its edge.", catLayout),
        e(".scrollTargetLayout", ".scrollTargetLayout()", "Marks a stack or grid as the set of targets a snapping scroll view should align to.", catLayout),
        e(".defaultScrollAnchor", ".defaultScrollAnchor(.bottom)", "Says where a scroll view starts — the top by default, the bottom for a chat.", catLayout),
        e(".coordinateSpace", ".coordinateSpace(.named(\"scroll\"))", "Names a view's space so children can measure themselves against it.", catLayout),
        e(".geometryGroup", ".geometryGroup()", "Lets subviews resolve their sizes together, which fixes jumpy transition layouts.", catLayout),
        e(".containerShape", ".containerShape(.rect(cornerRadius: 20))", "Sets the shape of the container itself, which children and ripples then respect.", catLayout),
        e(".layoutDirectionBehavior", ".layoutDirectionBehavior(.mirrors)", "Chooses whether a view mirrors, moves or stays put when the layout flips direction.", catLayout),

        // MARK: More shapes & effects
        e(".fill", "Circle().fill(.indigo)", "Paints the inside of a shape with a colour, gradient or any ShapeStyle.", catShapes),
        e(".stroke", "Circle().stroke(.indigo, lineWidth: 3)", "Draws the outline of a shape, centred on its edge.", catShapes),
        e(".strokeBorder", "Circle().strokeBorder(.indigo, lineWidth: 3)", "Draws the outline inside the shape's bounds, so it never grows the frame.", catShapes),
        e(".trim", "Circle().trim(from: 0, to: 0.6)", "Draws only part of a shape's path — the technique behind progress rings.", catShapes),
        e(".inset", "Circle().inset(by: 8)", "Shrinks a shape's path inwards, so a second shape can nest inside the first.", catShapes),
        e(".shadow(color:radius:x:y:)", ".shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 6)", "The full shadow: colour, blur, and the direction the light seems to come from.", catShapes),
        e(".drawingGroup", ".drawingGroup()", "Flattens a view into one rendered image, which can be much faster for many shapes.", catShapes),
        e(".visualEffect", ".visualEffect { content, proxy in content }", "Tweaks a view's rendering with geometry it can read, without changing layout.", catShapes),
        e(".layerEffect", ".layerEffect(shader, maxSampleOffset: .zero)", "Runs a Metal shader over the view, able to read neighbouring pixels — blurs and glass. The shader lives in a .metal file, so only the call is shown.", catShapes),
        e(".distortionEffect", ".distortionEffect(shader, maxSampleOffset: .zero)", "Moves a view's pixels with a shader, for ripples, page curls and warps. It needs a .metal shader beside it.", catShapes),
        e(".colorEffect", ".colorEffect(shader)", "Repaints the view's colours through a shader, pixel by pixel. It needs a .metal shader beside it.", catShapes),
        e(".projectionEffect", ".projectionEffect(ProjectionTransform())", "Applies a 3D projection matrix to a view — the maths under perspective tilts.", catShapes),
        e(".transformEffect", ".transformEffect(.identity)", "Applies a 2D affine transform, combining scale, rotation and translation in one.", catShapes),
        e(".mask(alignment:)", ".mask(alignment: .bottom) { Gradient() }", "Like `.mask`, but you choose which part of the mask lines up with the view.", catShapes),
        e(".blur(radius:opaque:)", ".blur(radius: 6, opaque: true)", "Blurs with a hint that the result is opaque, which lets the renderer skip extra work.", catShapes),
        e(".symbolVariant", ".symbolVariant(.fill)", "Switches an SF Symbol to its filled, circled or slash version without changing the name.", catShapes),
        e(".imageScale", ".imageScale(.large)", "The icon size a Label or a Button uses — small, medium or large within its text style.", catShapes),
        e(".interpolation", "Image(\"photo\").interpolation(.high)", "Chooses how a scaled image is resampled: none for pixel art, high for smooth photos.", catShapes),
        e(".antialiased", ".antialiased(true)", "Turns edge smoothing on or off, which pixel art usually wants off.", catShapes),
        e(".luminanceToAlpha", ".luminanceToAlpha()", "Turns brightness into transparency, so white becomes see-through.", catColour),

        // MARK: More colour
        e(".backgroundStyle", ".backgroundStyle(.thinMaterial)", "Fills the areas a view leaves behind, such as the rows of a list, without a background view.", catColour),
        e("LinearGradient", "LinearGradient(colors: [.indigo, .pink], startPoint: .top, endPoint: .bottom)", "A gradient that runs along a straight line between two points.", catColour),
        e("RadialGradient", "RadialGradient(colors: [.white, .indigo], center: .center, startRadius: 0, endRadius: 140)", "A gradient that spreads out from a centre point.", catColour),
        e("AngularGradient", "AngularGradient(colors: [.pink, .teal, .pink], center: .center)", "A gradient that sweeps around a circle, like a colour wheel.", catColour),

        // MARK: Styles
        e(".pickerStyle", ".pickerStyle(.segmented)", "Decides how a Picker draws its choice: menu, wheel, segments or inline rows.", catStyles),
        e(".formStyle", ".formStyle(.grouped)", "Picks how a Form lays itself out: grouped cards, columns on a wide screen, or a plain list.", "catStyles"),
        e(".groupBoxStyle", ".groupBoxStyle(.automatic)", "Chooses whether a GroupBox draws its box, or only groups its content.", "catStyles"),
        e(".labeledContentStyle", ".labeledContentStyle(.automatic)", "Decides how LabeledContent pairs a label with its value — stacked or on one row.", "catStyles"),
        e(".textFieldStyle", ".textFieldStyle(.roundedBorder)", "Picks how a text field draws itself: a rounded box, a plain line or a custom style.", catStyles),
        e(".progressViewStyle", ".progressViewStyle(.circular)", "Switches a ProgressView between a bar and a spinner.", catStyles),
        e(".toggleStyle", ".toggleStyle(.button)", "Draws a Toggle as a switch, a button or a checkbox, depending on the platform.", catStyles),
        e(".menuStyle", ".menuStyle(.borderlessButton)", "Changes how a Menu looks while keeping its behaviour.", catStyles),
        e(".menuOrder", ".menuOrder(.fixed)", "Keeps a menu in the order you wrote it, instead of letting iOS move the likely choice to the top.", "catStyles"),
        e(".menuIndicator", ".menuIndicator(.hidden)", "Shows or hides the chevron beside a menu label.", "catStyles"),
        e(".tableStyle", ".tableStyle(.inset)", "Chooses the table's look: inset, bordered or plain, on the platforms that have tables.", catStyles),
        e(".datePickerStyle", ".datePickerStyle(.graphical)", "Shows a date picker as a compact field, a wheel or a full calendar.", catStyles),
        e(".gaugeStyle", ".gaugeStyle(.accessoryCircular)", "Sets a Gauge's shape: circular, linear, or one of the accessory dials.", catStyles),
        e(".listStyle", ".listStyle(.insetGrouped)", "The way a List draws itself: plain rows, grouped cards, inset, sidebar.", catStyles),
        e(".listSectionIndexVisibility", ".listSectionIndexVisibility(.visible)", "Shows or hides the alphabetical index down the side of a List.", "catNavigation"),
        e(".headerProminence", ".headerProminence(.increased)", "Makes a Section header louder, or quieter, than the system's default.", "catNavigation"),
        e(".scrollContentBackground", ".scrollContentBackground(.hidden)", "Hides or shows the background a List or ScrollView draws behind its rows, so your own colour shows through.", "catNavigation"),
        e(".tabViewStyle", ".tabViewStyle(.page)", "Switches a TabView between a tab bar and a swiping set of pages.", catStyles),

        // MARK: More navigation
        e(".navigationBarBackButtonHidden", ".navigationBarBackButtonHidden(true)", "Hides the built-in back button so a screen can supply its own way back.", catNavigation),
        e(".navigationBarTitleDisplayMode", ".navigationBarTitleDisplayMode(.inline)", "Puts the title large and leading, or small and centred in the bar.", catNavigation),
        e("NavigationSplitView", "NavigationSplitView { Sidebar() } detail: { Detail() }", "A two- or three-column layout for bigger screens, falling back to a stack on iPhone.", catNavigation),
        e(".navigationSplitViewColumnWidth", ".navigationSplitViewColumnWidth(min: 130, ideal: 200, max: 260)", "Sets the width range of a NavigationSplitView's sidebar column.", "catNavigation"),
        e(".listItemTint", ".listItemTint(.indigo)", "Colours the icon of a list row without touching the row's text.", "catNavigation"),
        e(".navigationSplitViewStyle", ".navigationSplitViewStyle(.balanced)", "Chooses whether the sidebar or the detail gets the space when a split view is tight.", "catNavigation"),
        e(".toolbarRole", ".toolbarRole(.browser)", "Tells a navigation bar to lay out like a browser, with the title leading the buttons.", "catNavigation"),
        e(".tabItem", "View().tabItem { Label(\"Home\", systemImage: \"house\") }", "Names a screen inside a TabView, giving its tab a title and an icon.", catNavigation),
        e(".listRowSeparator", ".listRowSeparator(.hidden)", "Shows or hides the divider under one row, or tints it.", catNavigation),
        e(".listRowSeparatorTint", ".listRowSeparatorTint(.indigo)", "Colours the hairline between list rows without redrawing the rows.", "catNavigation"),
        e(".listSectionSeparator", ".listSectionSeparator(.hidden)", "Shows or hides the divider around a whole section.", catNavigation),
        e(".listRowSpacing", ".listRowSpacing(8)", "Puts a gap between the rows of an inset List.", catNavigation),
        e(".listSectionSpacing", ".listSectionSpacing(16)", "Puts space between the sections of a List, instead of the system's tight default.", "catNavigation"),
        e(".badge", ".badge(3)", "Adds a small count or status to a row or a tab, the way Mail shows unread mail.", catNavigation),
        e(".popover", ".popover(isPresented: $showing) { }", "Shows a floating panel anchored to the view, on iPad and Mac.", catNavigation),
        e(".presentationCompactAdaptation", ".presentationCompactAdaptation(.popover)", "Chooses what a popover becomes where there is no room — a sheet, by default.", "catNavigation"),
        e(".toolbarBackground", ".toolbarBackground(.visible, for: .navigationBar)", "Forces a bar's background on or off, instead of letting it fade in as you scroll.", catNavigation),
        e(".toolbarColorScheme", ".toolbarColorScheme(.dark, for: .navigationBar)", "Forces the bar's contents light or dark, whatever the screen behind it is.", "catNavigation"),
        e(".toolbarTitleMenu", ".toolbarTitleMenu { Button(\"Rename\") { } }", "Turns the navigation title into a menu, the way Notes does with folders.", catNavigation),
        e(".presentationBackground", ".presentationBackground(.thinMaterial)", "Gives a sheet its own background instead of the system's default surface.", catNavigation),
        e(".presentationBackgroundInteraction", ".presentationBackgroundInteraction(.enabled(upTo: .large))", "Lets the screen behind a low sheet still take taps and scrolls instead of being dimmed out.", catNavigation),
        e(".presentationCornerRadius", ".presentationCornerRadius(28)", "Rounds a sheet's corners to a radius of your own, past the system's default.", catNavigation),
        e(".presentationDragIndicator", ".presentationDragIndicator(.visible)", "Shows the grabber above a sheet, so it reads as something you can pull.", "catNavigation"),
        e(".interactiveDismissDisabled", ".interactiveDismissDisabled()", "Stops a sheet being swiped away, so unsaved work cannot be lost by accident.", catNavigation),
        e(".inspector", ".inspector(isPresented: $showing) { }", "Shows a side panel on regular-width screens and a sheet elsewhere.", catNavigation),
        e(".selectionDisabled", ".selectionDisabled()", "Keeps a row or control out of selection while still showing it.", catNavigation),
        e(".keyboardShortcut", ".keyboardShortcut(\"s\", modifiers: .command)", "Gives a button a keyboard shortcut. It only fires with a hardware keyboard attached, so an iPhone tap shows nothing.", catNavigation),

        // MARK: More interaction
        e(".onHover", ".onHover { inside in }", "Runs a closure as the pointer enters and leaves. There is no pointer on iPhone, so the card carries the call and its idea.", catInteraction),
        e(".hoverEffect", ".hoverEffect(.lift)", "The system's pointer effect — highlight, lift or spotlight. It needs a pointer, so an iPhone shows it doing nothing.", catInteraction),
        e(".focusable", ".focusable()", "Makes a view part of keyboard and remote navigation. Focus only appears with a keyboard attached, or on tvOS.", catInteraction),
        e(".defaultFocus", ".defaultFocus($focused, .first)", "Chooses which control takes focus when a screen appears. Without a keyboard there is no focus to move.", catInteraction),
        e(".highPriorityGesture", ".highPriorityGesture(TapGesture())", "Lets a gesture win over one already attached to the view inside.", catInteraction),
        e(".exclusively(before:)", ".gesture(first.exclusively(before: second))", "Runs the first gesture if it recognises, otherwise the second — never both.", catInteraction),
        e(".sequenced(before:)", ".gesture(longPress.sequenced(before: drag))", "Requires the first gesture to finish before the second begins, such as press then drag.", catInteraction),
        e(".draggable", "Text(\"Card\").draggable(\"Card\")", "Makes a view draggable to another app or another place in your own.", catInteraction),
        e(".onDrag", ".onDrag { NSItemProvider(object: \"SwiftUI\" as NSString) }", "Makes a view the thing you pick up in a drag, with what it carries.", "catInteraction"),
        e(".dropDestination", ".dropDestination(for: String.self) { items, _ in true }", "Accepts a drag of that type, giving you the dropped items and their location.", catInteraction),
        e(".onDrop", ".onDrop(of: [.text]) { providers in true }", "The older drop handler: receives item providers and says whether it took them.", "catInteraction"),
        e(".onGeometryChange", ".onGeometryChange(for: CGSize.self) { $0.size } action: { size = $0 }", "Reports a view's size or frame without a GeometryReader wrappering the layout.", catInteraction),
        e(".onScrollPhaseChange", ".onScrollPhaseChange { old, new in }", "Tells you when a scroll starts, idles, decelerates or bounces.", catLayout),
        e(".onScrollGeometryChange", ".onScrollGeometryChange(for: CGFloat.self) { $0.contentOffset.y } action: { _, y in }", "Reports a scroll view's offset and size as they change, without a GeometryReader.", "catLayout"),
        e(".help", ".help(\"Adds it to the list\")", "The tooltip shown on hover and read by VoiceOver when nothing else explains a control. VoiceOver reads it; the screen shows nothing.", catSystem),
        // MARK: More state & data
        e("@AppStorage", "@AppStorage(\"mode\") private var mode = \"light\"", "A value kept in UserDefaults that redraws the view when it changes.", catState),
        e("@SceneStorage", "@SceneStorage(\"tab\") private var tab = 0", "Per-scene state iOS restores for you, so each window can remember its own place.", catState),
        e("@Bindable", "@Bindable var model: Model", "Turns an @Observable object's properties into bindings without a custom binding each time.", catState),
        e(".onReceive", ".onReceive(timer) { date in }", "Runs a closure whenever a publisher emits, such as a timer or a notification.", catState),
        e(".onDisappear", ".onDisappear { }", "Runs as the view leaves the screen — where cleanup and saving belong.", catState),
        e(".task(id:)", ".task(id: query) { await search() }", "Restarts the async work whenever the id changes, cancelling the run it replaces.", catState),
        e(".environmentObject", ".environmentObject(store)", "Places an observable object in the environment, where any descendant can read it.", catState),

        // MARK: More animation
        e(".transition(.asymmetric)", ".transition(.asymmetric(insertion: .move(edge: .top), removal: .opacity))", "Different transitions going in and coming out, so a card can drop in and fade away.", catAnimation),
        e(".spring(duration:bounce:)", ".spring(duration: 0.6, bounce: 0.45)", "Builds a spring from a duration and how much it bounces — the modern, readable pair.", catAnimation),

        // MARK: More accessibility
        e(".accessibilityElement", ".accessibilityElement(children: .combine)", "Groups a container's children into one element, or hides them from VoiceOver.", catSystem),
        e(".accessibilityAddTraits", ".accessibilityAddTraits(.isButton)", "Tells VoiceOver the view behaves like a button, a header, a selected row or a link.", catSystem),
        e(".accessibilityIdentifier", ".accessibilityIdentifier(\"saveButton\")", "A stable name for tests to find the view by, separate from what VoiceOver reads.", catSystem),
        e(".accessibilityAction", ".accessibilityAction(named: \"Delete\") { delete() }", "Adds a custom action to the rotor, so VoiceOver can offer it as something to do.", catSystem),
        e(".accessibilityHeading", ".accessibilityHeading(.h2)", "Marks a view as a heading so VoiceOver can jump between sections.", catSystem),
        e(".accessibilitySortPriority", ".accessibilitySortPriority(2)", "Decides the reading order of elements that overlap or share a place.", catSystem),
        e(".accessibilityRepresentation", ".accessibilityRepresentation { Slider(value: $level) }", "Substitutes a different view for VoiceOver, so a drawn control can behave like a real one.", catSystem),
        e(".accessibilityChildren", ".accessibilityChildren { }", "Gives VoiceOver a set of children the view does not really have.", catSystem),
        e(".speechAdjustedPitch", ".speechAdjustedPitch(0.2)", "Raises or lowers how VoiceOver reads the text, up to an octave either way. It is heard, not seen.", catSystem),
        e(".speechAlwaysIncludesPunctuation", ".speechAlwaysIncludesPunctuation()", "Makes VoiceOver read punctuation aloud for this text. It changes the speech, not the drawing.", catSystem),
        e(".speechSpellsOutCharacters", ".speechSpellsOutCharacters()", "Has VoiceOver spell the text out letter by letter, for codes and initialisms. It is heard, not seen.", catSystem),

        // MARK: More iOS 26
        e(".glassEffectID", ".glassEffectID(\"play\", in: namespace)", "Names a glass view so the container can morph it into another one as it moves.", catModern),
        e(".glassEffectTransition", ".glassEffectTransition(.materialize)", "Chooses how a glass view appears and disappears — materialising, matching geometry or fading.", catModern),
        e(".searchToolbarBehavior", ".searchToolbarBehavior(.minimize)", "Lets the search field shrink into the toolbar as the reader scrolls.", catModern),
        e(".toolbarVisibility", ".toolbarVisibility(.hidden, for: .navigationBar)", "Shows or hides a whole bar, rather than one item inside it.", catModern),
        e(".writingToolsBehavior", ".writingToolsBehavior(.complete)", "Chooses how Apple Intelligence's Writing Tools appear over a text view: .default, .limited or .disabled. The menu appears on demand, so the tile shows the text view it covers.", catModern),
        e(".backgroundExtensionEffect", ".backgroundExtensionEffect()", "Extends a view's background under the bars around it, so an image runs edge to edge.", catModern),
        e(".symbolEffect(.drawOn)", ".symbolEffect(.drawOn, value: shown)", "Draws an SF Symbol on as if it were being sketched, or erases it away.", catModern),
        e(".tabViewBottomAccessory", ".tabViewBottomAccessory { PlayerBar() }", "Pins a small accessory above the tab bar, the way Music shows what is playing.", catModern)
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
    @State private var showsRecents = false
    @State private var showsSearch = false

    private var filtered: [GlossaryEntry] {
        var entries = Glossary.entries

        if showsFavourites {
            entries = entries.filter { progress.isStarred($0.name) }
        }

        if showsRecents {
            entries = entries
                .filter { progress.openedDates[$0.name] != nil }
                .sorted {
                    let left = progress.openedDates[$0.name] ?? .distantPast
                    let right = progress.openedDates[$1.name] ?? .distantPast
                    return left > right
                }
        }

        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return entries }

        // A word that names a subject — "text", "image", "sheet" — brings back
        // every modifier that works with it, not only the entries named after it.
        let subjects = GlossarySubject.subjects(matching: trimmed)

        return entries.filter { entry in
            if subjects.contains(GlossarySubject.subject(for: entry.name, category: entry.category)) {
                return true
            }

            let fields = [entry.name, entry.signature, entry.note]

            // A near miss such as "sacer" for "Spacer" still finds its entry.
            return SearchTerms.matches(trimmed, in: fields)
                || SearchTerms.matchesLoosely(trimmed, in: fields)
        }
    }

    /// The subject the query names, when it names one, for the note above the list.
    private var namedSubject: String? {
        let subjects = GlossarySubject.subjects(matching: query)
        return subjects.count == 1 ? subjects.first : nil
    }

    private var grouped: [GlossaryGroup] {
        if showsRecents {
            return filtered.isEmpty ? [] : [GlossaryGroup(id: "Recent", entries: filtered)]
        }

        return GlossarySubject.all.compactMap { subject in
            let items = filtered.filter {
                GlossarySubject.subject(for: $0.name, category: $0.category) == subject
            }
            return items.isEmpty ? nil : GlossaryGroup(id: subject, entries: items)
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
            .scrollDismissesKeyboard(.immediately)
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("Cheat sheet")
            .searchable(text: $query, prompt: "Search \(Glossary.entries.count) entries")
            .sheet(isPresented: $showsSearch) {
                GlossarySearchSheet(query: $query, total: Glossary.entries.count)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        withAnimation(.snappy) { showsSearch = true }
                    } label: {
                        Image(systemName: "magnifyingglass")
                    }
                    .accessibilityLabel("Search the cheat sheet")
                }

                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        CompareEntriesView()
                    } label: {
                        Image(systemName: "rectangle.split.2x1")
                    }
                    .accessibilityLabel("Compare two entries")
                }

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
                VStack(spacing: 6) {
                    filterBar

                    if let namedSubject {
                        Text("Showing all \(filtered.count) entries that work with \(namedSubject.lowercased())")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal, 16)
                            .padding(.bottom, 6)
                            .transition(.opacity)
                    }
                }
                .background(.bar)
            }
            .overlay {
                if grouped.isEmpty {
                    if showsRecents {
                        ContentUnavailableView(
                            "Nothing viewed yet",
                            systemImage: "clock",
                            description: Text("Open a few entries and they line up here, newest first.")
                        )
                    } else if showsFavourites {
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
            filterChip(title: "All", isOn: !showsFavourites && !showsRecents) {
                withAnimation(.snappy) {
                    showsFavourites = false
                    showsRecents = false
                }
            }

            filterChip(
                title: "Favourites",
                count: Glossary.entries.filter { progress.isStarred($0.name) }.count,
                isOn: showsFavourites
            ) {
                withAnimation(.snappy) {
                    showsFavourites = true
                    showsRecents = false
                }
            }

            filterChip(
                title: "Recent",
                count: progress.openedDates.count,
                isOn: showsRecents
            ) {
                withAnimation(.snappy) {
                    showsRecents = true
                    showsFavourites = false
                }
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

            if showsRecents, let date = progress.openedDates[entry.name] {
                Text(date, format: .relative(presentation: .named))
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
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
                PreviewCanvas(height: 264) {
                    demo.view(values)
                }
                .animation(.snappy, value: values)

                if !demo.params.isEmpty {
                    ParameterControls(values: $values, params: demo.params)
                }
            } else {
                GlossarySignatureCard(entry: entry)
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
        .previewStores()
}

/// A focused search field over the cheat sheet: type a name, or the thing you
/// are working on — text, image, button — and the sheet filters behind it.
struct GlossarySearchSheet: View {
    @Binding var query: String
    let total: Int

    @Environment(\.dismiss) private var dismiss
    @FocusState private var typing: Bool

    private let ideas = ["text", "image", "button", "list", "sheet", "animation", "colour", "safe area"]

    private var trimmed: String {
        query.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Entries whose name starts with what has been typed, then ones that only
    /// contain it, then anything whose note mentions it — a live shortlist.
    private var suggestions: [GlossaryEntry] {
        guard !trimmed.isEmpty else { return [] }
        let needle = trimmed.lowercased()

        let named = Glossary.entries.filter { $0.name.lowercased().hasPrefix(needle) }
        let containing = Glossary.entries.filter {
            !$0.name.lowercased().hasPrefix(needle) && $0.name.lowercased().contains(needle)
        }
        let described = Glossary.entries.filter { entry in
            guard !entry.name.lowercased().contains(needle) else { return false }
            let fields = [entry.signature, entry.note]
            // A near miss such as "sacer" for "Spacer" still shows its entry.
            return SearchTerms.matches(trimmed, in: fields)
                || SearchTerms.matchesLoosely(trimmed, in: [entry.name] + fields)
        }

        return Array((named + containing + described).prefix(8))
    }

    private var subjects: [String] {
        GlossarySubject.subjects(matching: trimmed).sorted()
    }

    private var suggestionsList: some View {
        VStack(alignment: .leading, spacing: 10) {
            if suggestions.isEmpty && subjects.isEmpty {
                Text("Nothing matches yet — try fewer letters, or a different word.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            } else {
                if !subjects.isEmpty {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Works with")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)

                        FlowRow(spacing: 8) {
                            ForEach(subjects, id: \.self) { subject in
                                Button {
                                    query = subject
                                } label: {
                                    Text(subject)
                                        .font(.subheadline.weight(.medium))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 7)
                                        .background(Theme.accent.opacity(0.12), in: .capsule)
                                        .foregroundStyle(Theme.accent)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }

                if !suggestions.isEmpty {
                    Text("Matching entries")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)

                    ScrollView {
                        VStack(spacing: 0) {
                            ForEach(suggestions) { entry in
                                Button {
                                    query = entry.name
                                    dismiss()
                                } label: {
                                    HStack(spacing: 10) {
                                        VStack(alignment: .leading, spacing: 1) {
                                            Text(entry.name)
                                                .font(.system(size: 14, weight: .semibold, design: .monospaced))
                                                .foregroundStyle(.primary)

                                            Text(entry.note)
                                                .font(.caption2)
                                                .foregroundStyle(.secondary)
                                                .lineLimit(1)
                                        }

                                        Spacer(minLength: 0)

                                        Image(systemName: "arrow.up.left")
                                            .font(.caption2)
                                            .foregroundStyle(.tertiary)
                                    }
                                    .padding(.vertical, 8)
                                    .contentShape(Rectangle())
                                }
                                .buttonStyle(.plain)

                                if entry.id != suggestions.last?.id {
                                    Divider()
                                }
                            }
                        }
                    }
                    .frame(maxHeight: 260)
                }
            }
        }
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(Theme.accent)

                    TextField("Search \(total) entries", text: $query)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .focused($typing)
                        .submitLabel(.search)
                        .onSubmit { dismiss() }

                    if !query.isEmpty {
                        Button {
                            query = ""
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(Color(uiColor: .tertiaryLabel))
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Clear the search")
                    }
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(Theme.accent.opacity(0.08), in: .rect(cornerRadius: 16))

                if trimmed.isEmpty {
                    Text("Search by name, or by what you are working with")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)

                    FlowRow(spacing: 8) {
                        ForEach(ideas, id: \.self) { idea in
                            Button {
                                query = idea
                            } label: {
                                Text(idea)
                                    .font(.subheadline.weight(.medium))
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(Theme.accent.opacity(0.12), in: .capsule)
                                    .foregroundStyle(Theme.accent)
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    Spacer(minLength: 0)
                } else {
                    suggestionsList

                    Spacer(minLength: 0)
                }

                Button {
                    dismiss()
                } label: {
                    Text(trimmed.isEmpty ? "Show all \(total) entries" : "Show every match")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Theme.accent, in: .rect(cornerRadius: 16))
                        .foregroundStyle(.white)
                }
                .buttonStyle(.plain)
            }
            .padding(20)
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
            .onAppear { typing = true }
        }
        .presentationDetents([.medium, .large])
    }
}

/// A row of chips that wraps onto as many lines as it needs.
private struct FlowRow: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? 320
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > width, x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }

        return CGSize(width: width, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX, x > bounds.minX {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0
            }
            subview.place(at: CGPoint(x: x, y: y), anchor: .topLeading, proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
