import SwiftUI

// Available themes in the app.
enum AppTheme: String, CaseIterable
{
    case core = "Core"
    case slate = "Slate"
    case dusk = "Dusk"
    case glacier = "Glacier"
    case foam = "Foam"
    case neoPink = "Neo Pink"
    case americana = "Americana"
    case softSage = "Soft Sage"
    case noirOrange = "Noir Orange"
    case crimson = "Crimson"
    case royale = "Royale"
    case dustyLavender = "Dusty Lavender"
    case midnightSakura = "Midnight Sakura"
    case vintageTeal = "Vintage Teal"
    case mistFade = "Mist Fade"
    case dune = "Dune"
    case eclipse = "Eclipse"
    case obsidian = "Obsidian"
    case mocha = "Mocha"
    
    var requiredLevel: Int
    {
        switch self
        {
        case .core: return 1
        case .slate: return 2
        case .dusk: return 3
        case .glacier: return 4
        case .foam: return 5
        case .neoPink: return 6
        case .americana: return 7
        case .softSage: return 8
        case .noirOrange: return 9
        case .crimson: return 10
        case .royale: return 11
        case .dustyLavender: return 12
        case .midnightSakura: return 13
        case .vintageTeal: return 14
        case .mistFade: return 15
        case .dune: return 16
        case .eclipse: return 17
        case .obsidian: return 18
        case .mocha: return 19
        }
    }
}

// Handles app theme colors.
struct ThemeManager
{
    static func background(for theme: AppTheme) -> Color
    {
        switch theme
        {
        case .core: return Color(hex: "0F1115")
        case .slate: return Color(hex: "31394C")
        case .dusk: return Color(hex: "10022A")
        case .glacier: return Color(hex: "555FA7")
        case .foam: return Color(hex: "464850")
        case .neoPink: return Color(hex: "36434A")
        case .americana: return Color(hex: "334B89")
        case .softSage: return Color(hex: "CFD864")
        case .noirOrange: return Color(hex: "161616")
        case .crimson: return Color(hex: "070709")
        case .royale: return Color(hex: "0B3289")
        case .dustyLavender: return Color(hex: "2E365A")
        case .midnightSakura: return Color(hex: "0E1B48")
        case .vintageTeal: return Color(hex: "121312")
        case .mistFade: return Color(hex: "191D23")
        case .dune: return Color(hex: "20212B")
        case .eclipse: return Color(hex: "121312")
        case .obsidian: return Color(hex: "0E1F2F")
        case .mocha: return Color(hex: "282019")
        }
    }
    
    static func card(for theme: AppTheme) -> Color
    {
        switch theme
        {
        case .core: return Color(hex: "1A1F27")
        case .slate: return Color(hex: "7A7F84")
        case .dusk: return Color(hex: "3D4D55")
        case .glacier: return Color(hex: "6381C2")
        case .foam: return Color(hex: "31333A")
        case .neoPink: return Color(hex: "E5D4C8")
        case .americana: return Color(hex: "E7A72C")
        case .softSage: return Color(hex: "FDE8D3")
        case .noirOrange: return Color(hex: "4B607F")
        case .crimson: return Color(hex: "4B2D2E")
        case .royale: return Color(hex: "FFF2DF")
        case .dustyLavender: return Color(hex: "6B597F")
        case .midnightSakura: return Color(hex: "27425D")
        case .vintageTeal: return Color(hex: "3E6868")
        case .mistFade: return Color(hex: "57707A")
        case .dune: return Color(hex: "73766A")
        case .eclipse: return Color(hex: "A67D43")
        case .obsidian: return Color(hex: "27425D")
        case .mocha: return Color(hex: "3F3028")
        }
    }
    
    static func accent(for theme: AppTheme) -> Color
    {
        switch theme
        {
        case .core: return Color(hex: "F3701E")
        case .slate: return Color(hex: "EDEDED")
        case .dusk: return Color(hex: "B58863")
        case .glacier: return Color(hex: "D35C9C")
        case .foam: return Color(hex: "90FDA9")
        case .neoPink: return Color(hex: "FF4777")
        case .americana: return Color(hex: "D13631")
        case .softSage: return Color(hex: "657166")
        case .noirOrange: return Color(hex: "F3701E")
        case .crimson: return Color(hex: "F42C1D")
        case .royale: return Color(hex: "DB3023")
        case .dustyLavender: return Color(hex: "BD6C73")
        case .midnightSakura: return Color(hex: "C18DB4")
        case .vintageTeal: return Color(hex: "C94E44")
        case .mistFade: return Color(hex: "C5BAC4")
        case .dune: return Color(hex: "EED7A5")
        case .eclipse: return Color(hex: "AD0013")
        case .obsidian: return Color(hex: "87A7D0")
        case .mocha: return Color(hex: "CD9B73")
        }
    }
    
    static func secondaryText(for theme: AppTheme) -> Color
    {
        switch theme
        {
        case .neoPink, .royale, .softSage:
            return Color(hex: "36434A")
        case .foam:
            return Color(hex: "BFEFCA")
        case .americana:
            return Color(hex: "FFE4A6")
        case .crimson:
            return Color(hex: "CFAAAA")
        case .dusk, .dune, .mocha:
            return Color(hex: "D8BFA8")
        case .glacier:
            return Color(hex: "D3ABD3")
        case .midnightSakura, .dustyLavender:
            return Color(hex: "D8C5DD")
        case .vintageTeal:
            return Color(hex: "C1AB85")
        case .noirOrange, .eclipse:
            return Color(hex: "A67D43")
        case .mistFade:
            return Color(hex: "DECDDC")
        default:
            return Color(hex: "9AA4B2")
        }
    }
    
    // Text used directly on the main app background.
    static func backgroundText(for theme: AppTheme) -> Color
    {
        switch theme
        {
        case .softSage:
            return Color(hex: "36434A")
        default:
            return .white
        }
    }
    
    // Text used inside theme cards.
    static func cardText(for theme: AppTheme) -> Color
    {
        switch theme
        {
        case .neoPink, .americana, .softSage, .royale:
            return Color(hex: "36434A")
        default:
            return .white
        }
    }
}

// Allows us to create colors using hex values like Color(hex: "FF4777").
extension Color
{
    init(hex: String)
    {
        let cleanedHex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        
        Scanner(string: cleanedHex).scanHexInt64(&int)
        
        let red = Double((int >> 16) & 0xFF) / 255.0
        let green = Double((int >> 8) & 0xFF) / 255.0
        let blue = Double(int & 0xFF) / 255.0
        
        self.init(red: red, green: green, blue: blue)
    }
}

// Keeps your old Color names working for now.
extension Color
{
    static let ascendraBackground = ThemeManager.background(for: .core)
    static let ascendraCard = ThemeManager.card(for: .core)
    static let ascendraOrange = ThemeManager.accent(for: .core)
    static let secondaryText = ThemeManager.secondaryText(for: .core)
}
