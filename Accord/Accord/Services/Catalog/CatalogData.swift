//
//  CatalogData.swift
//  Accord
//
//  Created by Dayô Araújo on 14/07/25.
//

import Foundation

/// The raw, hard-coded catalog that ships with the app.
///
/// `CatalogData` only *stores* data. Nothing in the app reads these arrays directly:
/// views and view models always go through a ``CatalogProviding`` implementation
/// (see ``StaticCatalog``), which makes it possible to replace the catalog with a fake in tests
/// or with a remote source in the future.
///
/// Image names (`image`, `symbol`) are keys in `Assets.xcassets`.
enum CatalogData {

    /// Every perfume available in the catalog.
    static let perfumes: [Card] = [
        Card(
            id: "serge-lutens-sarrasins",
            image: "serrasins",
            name: "Sarrasins",
            brand: "Serge Lutens",
            description: "Perfume que gira em torno de um jasmim denso e selvagem. As notas de couro e especiarias aparecem aos poucos, misturadas a um leve toque resinoso. O resultado é uma fragrância marcante, com uma presença escura que lembra o lado perigoso da noite. Não é um floral comum, ele impressiona pela intensidade e pelo ar misterioso.",
            families: [gourmand, spicy, fruity],
            top: [rose, orchid],
            heart: [peach],
            base: [vanilla, amber],
            width: 130,
            height: 200),

        Card(
            id: "guerlain-la-petite-robe-noire-black-perfecto",
            image: "black",
            name: "Black Perfecto",
            brand: "Guerlain",
            description: "A composição da fragrância traz uma rosa densa que vem acompanhada de notas de amêndoa amarga, couro leve e um toque licoroso de cereja escura. Tudo repousa sobre uma base de patchouli macio. É um floral doce com uma forte essência, como o contraste entre o delicado e o desafiador.",
            families: [floral, gourmand, aromatic],
            top: [rose, orchid],
            heart: [peach],
            base: [vanilla, amber],
            width: 120,
            height: 185),

        Card(
            id: "creed-queen-of-silk",
            image: "queen",
            name: "Queen of Silk",
            brand: "Creed",
            description: "A primeira borrifada lembra o toque da seda à noite. O açafrão aparece brilhando, seguido de madeiras quentes e um fundo de baunilha e couro. Tem também uma leveza especiada que equilibra a riqueza dos ingredientes. A fragrância evoca sensações de luxo e mistério, com uma bruma quase hipnótica.",
            families: [floral, gourmand, fruity],
            top: [rose, orchid],
            heart: [musk],
            base: [vanilla, amber],
            width: 120,
            height: 185),

        Card(
            id: "tokyomilk-tainted-love",
            image: "tainted",
            name: "Tainted Love",
            brand: "Tokyo Milk",
            description: "A primeira borrifada revela uma mistura de baunilha defumada com âmbar escuro. Depois, surge a orquídea acompanhada de especiarias que lembram o calor da pele. A base traz uma madeira seca que dá firmeza à composição. É um perfume doce e sombrio, como um carinho que esconde algo mais profundo.",
            families: [gourmand, spicy, fruity],
            top: [rose, orchid],
            heart: [musk],
            base: [vanilla, amber],
            width: 120,
            height: 180),

        Card(
            id: "sisley-soir-de-lune",
            image: "soir",
            name: "Soir de Lune",
            brand: "Sisley",
            description: "De início é revelada uma rosa picante cercada por notas secas e musgosas. A abertura cítrica desaparece rápido e dá lugar a acordes terrosos. Um toque de mel amargo aparece no final, trazendo um aspecto melancólico. É um perfume sério, que não atrai a atenção de imediato. Feito para noites silenciosas ou pensamentos que demoram a se resolver.",
            families: [aromatic, citric, woody],
            top: [rose, orchid],
            heart: [musk],
            base: [vanilla, amber],
            width: 120,
            height: 220),

        Card(
            id: "van-cleef-and-arpels-feerie-eau-de-parfum",
            image: "feerie",
            name: "Feerie",
            brand: "Van Cleef",
            description: "Fragrância que traz um ar de encantamento. A violeta brilha como cristal, acompanhada de frutas leves e flores delicadas. Os acordes evocam a sensação de estar em um jardim ao amanhecer, com o chão coberto de orvalho. A base almiscarada harmoniza todas as notas com suavidade.",
            families: [gourmand, spicy, fruity],
            top: [rose, orchid],
            heart: [musk],
            base: [vanilla, amber],
            width: 110,
            height: 185),

        Card(
            id: "dior-poison",
            image: "poison",
            name: "Poison",
            brand: "Dior",
            description: "Intensa desde o início, essa fragrância mistura ameixa madura com especiarias e flores exuberantes. A presença da tuberosa, do incenso e do sândalo cria uma atmosfera hipnótica. É um perfume com ar teatral e magnético, feito para falar alto e deixar rastros.",
            families: [fruity, gourmand, woody],
            top: [rose, orchid],
            heart: [wood],
            base: [vanilla, amber],
            width: 120,
            height: 215),

        Card(
            id: "superfumista-plum-de-velours",
            image: "plum",
            name: "Plum de Velours",
            brand: "Superfumista",
            description: "Ameixa, incenso e madeira se unem aqui de forma serena. A rosa aparece de com discrição, como se estivesse escondida entre tecidos grossos em uma tarde de outono. Tudo é muito delicado, mas com profundidade. Não há exagero nem doçura em excesso, só uma elegância silenciosa. É um perfume para momentos calmos, para quem encontra beleza nos detalhes pequenos e no tempo que passa devagar.",
            families: [fruity, citric, woody],
            top: [rose, orchid],
            heart: [wood],
            base: [vanilla, amber],
            width: 110,
            height: 185),
    ]

    /// Every olfactory family shown in the home carousel.
    static let families: [Family] = [fruity, floral, citric, aromatic, spicy, woody, gourmand]

    /// Every olfactory note shown in the home list.
    static let notes: [NoteCard] = [orchid, peach, rose, musk, wood, vanilla, amber]

    // MARK: - Families

    private static let fruity = Family(id: "fruity", image: "fruity.dy", name: "Frutado", symbol: "fruity.sy", trailing: 200)
    private static let floral = Family(id: "floral", image: "floral.dy", name: "Floral", symbol: "floral.sy", trailing: 260)
    private static let citric = Family(id: "citrus", image: "citric.dy", name: "Cítrico", symbol: "citric.sy", trailing: 230)
    private static let aromatic = Family(id: "aromatic", image: "aromatic.dy", name: "Aromático", symbol: "aromatic.sy", trailing: 180)
    private static let spicy = Family(id: "spicy", image: "spicy.dy", name: "Especiado", symbol: "spicy.sy", trailing: 180)
    private static let woody = Family(id: "woody", image: "woody.dy", name: "Amadeirado", symbol: "woody.sy", trailing: 140)
    private static let gourmand = Family(id: "gourmand", image: "gourmand.dy", name: "Gourmand", symbol: "gourmand.sy", trailing: 160)

    // MARK: - Notes

    private static let orchid = NoteCard(id: "orchid", image: "orchid", name: "Orquídea", width: 90, height: 90)
    private static let peach = NoteCard(id: "peach", image: "peach", name: "Pêssego", width: 90, height: 90)
    private static let rose = NoteCard(id: "rose", image: "rose", name: "Rosa", width: 85, height: 85)
    private static let musk = NoteCard(id: "musk", image: "musk", name: "Almíscar", width: 90, height: 90)
    private static let wood = NoteCard(id: "wood", image: "wood", name: "Madeira", width: 90, height: 90)
    private static let vanilla = NoteCard(id: "vanilla", image: "vanilla", name: "Baunilha", width: 85, height: 85)
    private static let amber = NoteCard(id: "amber", image: "amber", name: "Âmbar", width: 85, height: 85)
}
