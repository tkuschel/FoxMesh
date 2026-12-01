// ============================================================================
// FoxMesh Protocol v1.0-DRAFT — Offizielles Technisches Referenzhandbuch (Deutsch)
// Maintainer: OE3TKT, Tom
// ============================================================================
#import "@preview/cetz:0.4.0"

#let brand-orange = rgb("#ff5500")
#let brand-dark   = rgb("#1a1a1a")
#let brand-gray   = rgb("#f4f4f6")
#let border-gray  = rgb("#c8c8d0")
#let sans-font    = "DejaVu Sans Mono"
#let heart        = box(
  width: 7pt,
  baseline: 1pt,
  image(
    bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'><path fill='#ff5500' d='M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z'/></svg>"),
    format: "svg"
  )
)

#set document(
  title: "FoxMesh Protokoll v1.0 (Entwurf) — Technische Spezifikation & Handbuch",
  author: "OE3TKT, Tom",
)

#set page(
  paper: "a4",
  margin: (x: 2cm, top: 3.2cm, bottom: 2.8cm),
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 8.5pt, fill: luma(110), font: sans-font)
      grid(
        columns: (1fr, 1fr),
        align(left)[*FoxMesh Protokoll v1.0-DRAFT* — ARDF-Mesh-Spezifikation],
        align(right)[Seite #counter(page).display("1 von 1", both: true)]
      )
      v(-4pt)
      line(length: 100%, stroke: 0.5pt + border-gray)
    }
  },
  footer: context {
    set text(size: 8pt, fill: luma(120), font: sans-font)
    line(length: 100%, stroke: 0.5pt + border-gray)
    v(-2pt)
    grid(
      columns: (1fr, 1fr),
      align(left)[Maintained by *OE3TKT, Tom*],
      align(right)[Typeset with #link("https://typst.app")[Typst] #heart]
    )
  }
)

// Typografie-Einstellungen
#set text(font: "Libertinus Serif", lang: "de", size: 10.5pt, fill: brand-dark)
#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.1")

// Ungünstige Seitenumbrüche in Tabellen, Zellen und Überschriften vermeiden
#show table: set block(breakable: false)
#show table.cell: set block(breakable: false)
#show heading: set block(sticky: true)

#show heading.where(level: 1): it => {
  v(1.2em)
  block(below: 0.6em, sticky: true)[
    #text(font: sans-font, size: 16pt, weight: "bold", fill: brand-dark, it)
    #v(-4pt)
    #line(length: 100%, stroke: 1.5pt + brand-orange)
  ]
}

#show heading.where(level: 2): it => {
  v(0.9em)
  text(font: sans-font, size: 12.5pt, weight: "bold", fill: brand-dark, it)
}

#show heading.where(level: 3): it => {
  v(0.7em)
  text(font: sans-font, size: 10.5pt, weight: "bold", fill: rgb("#444444"), it)
}

// Inline-Code & Codeblock-Styling
#show raw.where(block: false): box.with(
  fill: brand-gray,
  inset: (x: 3pt, y: 0pt),
  outset: (y: 2pt),
  radius: 2pt,
)

#show raw.where(block: true): block.with(
  width: 100%,
  fill: rgb("#f8f9fa"),
  stroke: 0.5pt + border-gray,
  inset: 10pt,
  radius: 4pt,
)

// Hilfsfunktionen
#let header-cells(..cells) = {
  cells.pos().map(cell => text(font: sans-font, size: 9pt, weight: "bold", fill: brand-dark)[#cell])
}

#let callout(title, body, accent: brand-orange) = {
  block(
    width: 100%,
    breakable: false,
    fill: accent.lighten(93%),
    stroke: (left: 3pt + accent),
    inset: 10pt,
    radius: (right: 4pt),
    [
      #text(font: sans-font, size: 9pt, weight: "bold", fill: accent)[#upper(title)] \
      #v(2pt)
      #body
    ]
  )
}

// ============================================================================
// HEADER-BANNER (Fuchs + ARDF-Postenschirm-Logo)
// ============================================================================
#place(top + left, dy: -2.1cm)[
  #grid(
    columns: (54pt, 1fr, auto),
    gutter: 14pt,
    align: horizon,
    // ARDF-Postenschirm (Orange/Weißes Dreieck) + Stilisierter Fuchs
    rect(width: 50pt, height: 50pt, stroke: 1.2pt + brand-dark, fill: white, inset: 0pt)[
      #place(top + left)[
        #polygon(
          fill: brand-orange,
          (0.6pt, 49.4pt),
          (49.4pt, 0.6pt),
          (49.4pt, 49.4pt)
        )
      ]
      #place(center + horizon, dx: -5pt, dy: -4pt)[
        #polygon(
          fill: brand-dark,
          (0pt, 0pt),    // Linkes Ohr Spitze
          (7pt, 7pt),    // Kopf Mitte oben
          (14pt, 0pt),   // Rechtes Ohr Spitze
          (14pt, 11pt),  // Rechte Wange
          (7pt, 18pt),   // Schnauze unten
          (0pt, 11pt)    // Linke Wange
        )
      ]
    ],
    [
      #text(font: sans-font, size: 24pt, weight: "bold", tracking: 0.5pt, fill: brand-dark)[FoxMesh] \
      #v(-6pt)
      #text(font: sans-font, size: 10pt, weight: "semibold", fill: brand-orange)[
        Amateur Radio Direction Finding (ARDF) Mesh-Protokoll
      ]
    ],
    align(right)[
      #rect(fill: brand-gray, stroke: 0.5pt + border-gray, radius: 4pt, inset: 8pt)[
        #set text(font: sans-font, size: 8.5pt)
        *Status:* #text(fill: brand-orange, weight: "bold")[DRAFT] \
        *Version:* 1.0 \
        *Frequenz:* 434,850 MHz \
        *Sync-Word:* 0x42
      ]
    ]
  )
]

#v(0.75cm)

#callout("Entwurfsstatus & Verbindlichkeitshinweis")[
  *Arbeitsentwurf (v1.0-DRAFT):* Diese Spezifikation befindet sich derzeit in aktiver Entwicklung und wurde noch nicht als finale Version veröffentlicht. \
  Die englische Fassung ist die verbindliche Referenzspezifikation. Im Zweifelsfall oder bei Übersetzungsabweichungen gilt der englische Originaltext. \
  #link("foxmesh_en_v1_draft.pdf")[_Englische Version anzeigen (foxmesh_en_v1_draft.pdf)_]
]

#v(0.5em)
#outline(title: [Inhaltsverzeichnis], indent: auto, depth: 3)

// ============================================================================
// ABSCHNITT 1: SYSTEMARCHITEKTUR & HF-BITÜBERTRAGUNGSSCHICHT
// ============================================================================
= Systemarchitektur & HF-Bitübertragungsschicht

FoxMesh ist ein schlankes, stromsparendes LoRa-Mesh-Protokoll, das speziell für Wettbewerbe im *Amateurfunkpeilen (ARDF)* entwickelt wurde. Es verbindet menschenlesbare Amateurfunk-Rufzeichenkonventionen mit strikt an 32-Bit-Wortgrenzen ausgerichteten Binärdatenpaketen für eine verzögerungsfreie Zero-Copy-Verarbeitung auf ESP32-Mikrocontrollern.

== Protokollschicht-Architektur & On-Air-Kapselung

FoxMesh implementiert einen schlanken, eingebetteten Protokollstapel auf Basis des OSI-Referenzmodells, der auf IP/UDP-Overhead verzichtet und gleichzeitig eine strikte Hardware-Isolation sowie Multi-Hop-Zuverlässigkeit gewährleistet.

#block(breakable: false, width: 100%)[
  #text(font: sans-font, size: 9pt, weight: "bold", fill: brand-dark)[A) On-Air-LoRa-Bitübertragungsrahmen & Schichtkapselung (Posten-Beispiel)]
  #v(4pt)
  #rect(width: 100%, stroke: 0.5pt + border-gray, fill: brand-gray.lighten(40%), radius: 4pt, inset: 10pt)[
    #set text(font: sans-font, size: 7.5pt)
    *Schicht 1 — Semtech LoRa PHY-Frame (`434,850 MHz`, `SF9`, `BW 125 kHz`, `CR 4/5`):*
    #v(3pt)
    #grid(
      columns: (1.3fr, 1.3fr, 1.5fr, 4.4fr, 1.3fr),
      gutter: 3pt,
      align: center,
      rect(width: 100%, fill: white, stroke: 0.6pt + border-gray, radius: 3pt, inset: 5pt)[
        *Präambel* \ #text(size: 6.8pt)[`8 Symbole`]
      ],
      rect(width: 100%, fill: brand-orange.lighten(85%), stroke: 0.8pt + brand-orange, radius: 3pt, inset: 5pt)[
        *Sync-Word* \ #text(size: 6.8pt)[`0x42` (`2 Sym`)]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + border-gray, radius: 3pt, inset: 5pt)[
        *PHY-Header* \ #text(size: 6.8pt)[Explicit (`2 B`)]
      ],
      rect(width: 100%, fill: rgb("#1e6b52").lighten(88%), stroke: 0.8pt + rgb("#1e6b52"), radius: 3pt, inset: 5pt)[
        *PHY-Payload (FoxMesh-Frame)* \ #text(size: 6.8pt)[`11 Bytes` (Posten) / `16+5n Bytes` (Beacon)]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + border-gray, radius: 3pt, inset: 5pt)[
        *HW-CRC* \ #text(size: 6.8pt)[`16-Bit` (`2 B`)]
      ]
    )

    #v(8pt)
    *Aufbau der 11-Byte-PHY-Payload (Schichten 2 bis 7):*
    #v(3pt)
    #grid(
      columns: (1.5fr, 1.6fr, 1.8fr, 2.5fr, 1.8fr, 1.2fr),
      gutter: 3pt,
      align: center,
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Byte 0* \ `FrameCtrl` \ #text(size: 6.5pt, fill: brand-orange)[L2/L4-Header]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Bytes 1–2* \ `Quell-SSID` \ #text(size: 6.5pt, fill: brand-orange)[L2-Adresse]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Byte 3* \ `Ziel (M)` \ #text(size: 6.5pt, fill: rgb("#1e6b52"))[L3-Routing]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Bytes 4–7* \ `timestamp_ms` \ #text(size: 6.5pt, fill: luma(90))[L7-ARDF-Daten]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Bytes 8–9* \ `runner_id` \ #text(size: 6.5pt, fill: luma(90))[L7-Läufer-ID]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Byte 10* \ `HopCount` \ #text(size: 6.5pt, fill: rgb("#1e6b52"))[L3-Trace]
      ]
    )
  ]
]

#v(6pt)

#table(
  columns: (1.8fr, 2.5fr, 4.7fr),
  align: (left, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("OSI-Schicht", "FoxMesh-Teilschicht", "Aufgaben & Protokollmechanismen")
  ),

  [*Schicht 1 (Bitübertragung)*], [LoRa-CSS-Funk (`SX126x/127x`)], [
    Moduliert Chirp-Spread-Spectrum-Frames auf `434,850 MHz` (`SF9`, `125 kHz`). Hardware-Sync-Word (`0x42`) und 16-Bit-Payload-CRC verwerfen fremden Funkverkehr bereits vor dem Wecken der MCU.
  ],
  [*Schicht 2 (Sicherung)*], [TDMA-MAC & Framing], [
    Setzt die 5-Minuten-ARDF-TX-Sendesperren der Füchse sowie die deterministischen $250 "ms"$-Sub-Slots durch. Stellt jedem Frame den 1-Byte-`Frame Control`-Header und die 2-Byte-ASCII-`SSID` voran.
  ],
  [*Schicht 3 (Vermittlung)*], [Mesh-Routing & Hop-Steuerung], [
    Leitet Pakete an Ziel-SSIDs (`0..31` in Byte `M`) weiter, inkrementiert Hop-Zähler (`0..7`), verwirft Routing-Schleifen und erkennt aktive Nachbarn über Beacon-`xRSq`-Tabellen.
  ],
  [*Schicht 4 (Transport)*], [QoS-2-Zuverlässigkeits-Engine], [
    Bietet Ende-zu-Ende-Zustellgarantien über `Checkpoint ACK`-Frames (`0x10`), konfigurierbare Wiederholungs-Timer (Standard: 4 Versuche) und tupelbasierte Duplikatfilterung.
  ],
  [*Schicht 7 (Anwendung)*], [ARDF-Telemetrie & Konformität], [
    Kodiert RFID/NFC-Postenstempel (`runner_id`, UTC-`timestamp_ms`), Batteriestatus sowie regelmäßige Amateurfunk-Rufzeichenaussendungen (`OE3TKT`).
  ]
)


== Automatische Stationen an ARDF-Sendestellen (Füchse)

Jeder ARDF-Sendeknoten („Fuchs“) sendet regelmäßig seine Stationskennung sowie Telemetriedaten über den LoRa-Mesh-Kanal aus:

- *Sendeplanung:* Telemetrie-Aussendungen erfolgen ausschließlich in Sendepausen, in denen der Fuchs nicht aktiv auf dem 80m- oder 2m-Peilband tastet, um HF-Störungen und Spannungseinbrüche der Stromversorgung zu vermeiden.
- *Zeitsynchronisation:* Zeitstempel in den Baken ermöglichen benachbarten Mesh-Knoten das Nachführen ihrer lokalen Uhren ohne permanenten GPS-Empfang.
- *Regulatorische Kennung:* Regelmäßige Aussendungen erfüllen die gesetzliche Rufzeichenpflicht des Amateurfunks unter Verwendung des Rufzeichens des Veranstalters bzw. der Leitstation (z. B. _OE3TKT_).

== LoRa-Bitübertragungsschicht, Frequenzplan & Link-Budget

FoxMesh arbeitet im *70-cm-Amateurfunkband* auf *434,850 MHz* mit einem dedizierten *LoRa-Sync-Word `0x42`*, um den ARDF-Wettkampfverkehr sauber von ISM-Geräten, CubeSats und allgemeinen Amateurfunk-Meshes zu trennen.

=== Verbindliche HF-Konfiguration (Österreich / IARU-Region 1)

#table(
  columns: (2.2fr, 2.2fr, 4.6fr),
  align: (left, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Parameter", "Verbindlicher Wert", "Technische & Regulatorische Begründung")
  ),

  [Mittenfrequenz], [`434,850 MHz`], [
    Liegt innerhalb der primären österreichischen 70-cm-Amateurfunkzuweisung (`430,000–439,100 MHz`) direkt oberhalb des ISM/SRD-Segments (`433,050–434,790 MHz`) und vermeidet Kollisionen mit LoRa-APRS (`433,775 MHz`) und MeshCom (`433,175 MHz`).
  ],
  [LoRa Sync-Word], [`0x42` (SX126x: `0x4424`)], [
    Der Hardware-Präambelfilter verwirft fremde Private-/CubeSat- (`0x12`), Meshtastic/MeshCom- (`0x2B`) und LoRaWAN-Frames (`0x34`) bereits vor einem MCU-Interrupt.
  ],
  [Spreading Factor], [`SF9` (Standard)], [
    Optimaler Kompromiss zwischen Link-Budget im dichten Wald/Gelände (`-132 dBm` Empfindlichkeit) und kurzer Sendezeit (`144,4 ms` pro Stempelvorgang).
  ],
  [Kanalbandbreite], [`125 kHz`], [
    Schmalbandiger Standard-LoRa-Kanal (`434,7875–434,9125 MHz`), dessen belegtes Spektrum vollständig oberhalb der `434,790 MHz`-ISM-Grenze liegt.
  ],
  [Coding Rate], [`4/5` (`CR = 1`) \ _(Optional: `4/7`)_], [
    Geringer Overhead bei der Vorwärtsfehlerkorrektur; verlässt sich für Neuübertragungen auf FoxMesh-QoS-2-Acks. Optional kann in stark gestörten stadtnahen Umgebungen `4/7` (`CR = 3`) verwendet werden.
  ],
  [Präambel & CRC], [`8 Symbole` / `CRC ON`], [
    Explicit-Header-Modus mit aktivierter hardwareseitiger 16-Bit-Payload-CRC.
  ],
  [TX-Sendeleistung], [`+14 dBm` bis `+20 dBm` \ (`25 mW` – `100 mW`)], [
    Pro Knoten konfigurierbar; die primäre Amateurfunkzuweisung erlaubt höhere Strahlungsleistungen als ISM-Limits (`10 mW`) bei gleichzeitig hoher Akkulaufzeit.
  ]
)

#callout("Amateurfunkrechtliche Hinweise für Österreich (AFV / ÖVSV)", accent: brand-orange)[
  Der Betrieb auf *434,850 MHz* außerhalb des 433-MHz-ISM-Segments setzt eine gültige Amateurfunkbewilligung voraus (z. B. `OE3TKT`):
  1. *Keine Verschlüsselung:* Sämtliche Frames (Baken und Postenmeldungen) müssen unverschlüsselt im offenen Binär-/ASCII-Format übertragen werden.
  2. *Rufzeichenkennung:* Jeder Fuchs- und Postenknoten muss das Rufzeichen des Veranstalters regelmäßig über den Beacon-Frame (Abschnitt 2) aussenden.
]

#block(breakable: false, width: 100%)[
  #text(font: sans-font, size: 9pt, weight: "bold", fill: brand-dark)[
    SDR-Wasserfall-Spektrogramm — FoxMesh LoRa PHY-Frame (`434,850 MHz`, `125 kHz BW`, `SF9`)
  ]
  #v(4pt)
  #rect(width: 100%, stroke: 0.5pt + border-gray, fill: brand-gray.lighten(40%), radius: 4pt, inset: 8pt)[
    #align(center)[
      #cetz.canvas(length: 1cm, {
        import cetz.draw: rect, line, content

        // --- Farben ---
        let bg-dark     = rgb("#11141c")
        let grid-line   = rgb("#283042")
        let chirp-pre   = rgb("#00e5ff")
        let chirp-sync  = rgb("#ff5500")
        let chirp-sfd   = rgb("#ffd166")
        let chirp-data  = rgb("#4ade80")
        let c-teal      = rgb("#1e6b52")

        let w = 7.6
        let h = 7.2

        // 1. Dunkler SDR-Hintergrund & Frequenzraster
        rect((0, 0), (w, h), fill: bg-dark, stroke: 0.8pt + brand-dark)

        for i in (1, 2, 3, 4, 5, 6, 7) {
          let x = i * (w / 8)
          if i == 4 {
            line((x, 0), (x, h), stroke: stroke(paint: chirp-sync.transparentize(40%), thickness: 0.6pt, dash: "dashed"))
          } else {
            line((x, 0), (x, h), stroke: 0.4pt + grid-line)
          }
        }

        // --- Hilfsfunktion: Gebrochener Data-Chirp ---
        let draw-wrapped-chirp(y0, dy, f0, col) = {
          let st = stroke(paint: col, thickness: 1.1pt, cap: "round")
          if f0 <= 0.02 {
            line((0, y0), (w, y0 + dy), stroke: st)
          } else {
            let y-wrap = y0 + dy * (1.0 - f0)
            line((f0 * w, y0), (w, y-wrap), stroke: st)
            line((0, y-wrap), (f0 * w, y0 + dy), stroke: st)
          }
        }

        // 2. PRÄAMBEL: 8 Up-Chirps (y: 0.25 .. 1.85)
        let dy-sym = 0.20
        let st-pre = stroke(paint: chirp-pre, thickness: 1.15pt, cap: "round")
        for i in range(0, 8) {
          let y = 0.25 + i * dy-sym
          line((0.05, y), (w - 0.05, y + dy-sym), stroke: st-pre)
        }

        // 3. SYNC WORD 0x42: 2 versetzte Up-Chirps (y: 1.95 .. 2.45)
        draw-wrapped-chirp(1.95, 0.25, 0.25, chirp-sync)
        draw-wrapped-chirp(2.20, 0.25, 0.125, chirp-sync)

        // 4. SFD: 2,25 Down-Chirps (y: 2.55 .. 3.15)
        let st-sfd = stroke(paint: chirp-sfd, thickness: 1.15pt, cap: "round")
        line((w - 0.05, 2.55), (0.05, 2.80), stroke: st-sfd)
        line((w - 0.05, 2.80), (0.05, 3.05), stroke: st-sfd)
        line((w - 0.05, 3.05), (w * 0.75, 3.12), stroke: st-sfd)

        // 5. PHY-HEADER & PAYLOAD: SF9-Data-Chirps (y: 3.25 .. 6.95)
        let offsets = (0.18, 0.72, 0.41, 0.85, 0.10, 0.56, 0.33, 0.91, 0.64, 0.22, 0.79, 0.48, 0.14, 0.68, 0.37, 0.82, 0.51, 0.29)
        for (idx, f0) in offsets.enumerate() {
          let y = 3.25 + idx * dy-sym
          draw-wrapped-chirp(y, dy-sym, f0, chirp-data)
        }

        // 6. Frequenz-Achse (unten)
        content((0, -0.15), anchor: "north-west", padding: 2pt, text(font: sans-font, size: 6.5pt, fill: brand-dark)[`434,7875 MHz` \ (-62,5 kHz)])
        content((w / 2, -0.15), anchor: "north", padding: 2pt, text(font: sans-font, size: 6.8pt, weight: "bold", fill: chirp-sync)[`434,8500 MHz` \ (Mitte)])
        content((w, -0.15), anchor: "north-east", padding: 2pt, text(font: sans-font, size: 6.5pt, fill: brand-dark)[`434,9125 MHz` \ (+62,5 kHz)])

        // 7. Zeit-Pfeil (links)
        line((-0.35, 0.2), (-0.35, h - 0.2), mark: (end: ">", fill: brand-dark), stroke: 0.7pt + brand-dark)
        content((-0.55, h / 2), angle: 90deg, text(font: sans-font, size: 7pt, weight: "bold", fill: brand-dark)[Zeit ($t$)])

        // 8. Klammern & Beschriftungen (rechts, mit y-Offset gegen Überlappung)
        let draw-bracket(y1, y2, y-text, col, title, sub) = {
          let bx = w + 0.15
          line((bx, y1 + 0.02), (bx + 0.14, y1 + 0.02), (bx + 0.14, y2 - 0.02), (bx, y2 - 0.02), stroke: 0.8pt + col)
          line((bx + 0.14, (y1 + y2) / 2), (bx + 0.26, y-text), stroke: 0.5pt + col)
          content((bx + 0.30, y-text), anchor: "west", [
            #text(font: sans-font, size: 7pt, weight: "bold", fill: col)[#title] \
            #text(font: sans-font, size: 6.3pt, fill: brand-dark)[#sub]
          ])
        }

        draw-bracket(0.25, 1.85, 0.95, c-teal, "1. Präambel", "8 Up-Chirps (32,8 ms)")
        draw-bracket(1.95, 2.45, 2.05, chirp-sync, "2. Sync-Word 0x42", "2 versetzte Chirps (8,2 ms)")
        draw-bracket(2.55, 3.12, 3.05, rgb("#b45309"), "3. SFD-Trenner", "2,25 Down-Chirps (9,2 ms)")
        draw-bracket(3.25, 6.85, 5.05, c-teal, "4. Header & Payload", "23 SF9-Data-Chirps (94,2 ms)")
      })
    ]
  ]
]



=== Vergleich der Sync-Word-Isolation

#table(
  columns: (1.7fr, 1.3fr, 1.5fr, 4.5fr),
  align: (left, center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else if y == 1 { brand-orange.lighten(88%) } else { none },

  table.header(
    ..header-cells("Netzwerk / Standard", "SX127x", "SX126x", "Isolations- & Koexistenzverhalten")
  ),

  [*FoxMesh (Verbindlich)*], [`0x42`], [`0x4424`], [Dediziertes ARDF-Wettkampf-Mesh auf `434,850 MHz`.],
  [Private / CubeSats], [`0x12`], [`0x1424`], [Standard-Semtech-Sync-Word für TinyGS / Amateur-CubeSats.],
  [Meshtastic / MeshCom], [`0x2B`], [`0x24B4`], [Zivile & Amateurfunk-Off-Grid-Meshes (`433,175 MHz`); in Hardware getrennt.],
  [LoRaWAN Public], [`0x34`], [`0x3444`], [Kommerzielle LPWAN-Netze (TTN / Helium); wird auf PHY-Ebene verworfen.]
)

=== Time-on-Air (ToA) Budget nach Frametyp

Berechnet nach dem Semtech-SX126x/SX127x-Symboltiming-Modell (`BW = 125 kHz`, `CR = 4/5`, `8-Symbol-Präambel`, `Explicit Header`, `CRC ON`):

#table(
  columns: (2.2fr, 1.3fr, 1.3fr, 1.3fr, 2.9fr),
  align: (left, center, center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else if y == 2 { brand-orange.lighten(88%) } else { none },

  table.header(
    ..header-cells("Modulationsprofil", "Posten (11 B)", "Beacon 0 Nb (16 B)", "Beacon 4 Nb (36 B)", "Einsatzszenario")
  ),

  [`SF8` / `125 kHz` / `4:5`], [`82,4 ms`], [`92,7 ms`], [`143,9 ms`], [Sprint-Bewerbe mit hoher Läuferdichte (> 300 Teilnehmer)],
  [*`SF9` / `125 kHz` / `4:5`*], [*`144,4 ms`*], [*`164,9 ms`*], [*`267,3 ms`*], [*Standardprofil* — bewaldetes / hügeliges Gelände],
  [`SF10` / `125 kHz` / `4:5`], [`288,8 ms`], [`329,7 ms`], [`493,6 ms`], [Tiefe Täler / alpine Weitbereichs-Relais],
)

- *LoRa-Symbolzeit ($T_"sym"$):* Ein LoRa-Chirp-Symbol kodiert $"SF"$ Rohbits ($9" Bits"$ beim Standardwert `SF9` bzw. $7,2" Netto-Nutzbits"$ nach `CR 4/5`-Vorwärtsfehlerkorrektur) über eine Symboldauer von $T_"sym" = 2^"SF" / "BW" = 4,096" ms"$ (`SF9` / `125 kHz`).
- *Symbolbudget für Postenmeldungen:* Ein 11-Byte-Posten-Frame benötigt $12,25$ Präambel-/Sync-Symbole ($50,2" ms"$) zuzüglich $23$ kodierter Header-/Payload-/CRC-Symbole ($94,2" ms"$), was insgesamt $35,25" Symbole"$ ($144,4" ms"$) ergibt.

//============================================================================
// ABSCHNITT 2: FRAME-HEADER & BEACON-SPEZIFIKATION
//============================================================================
= Gemeinsamer Frame-Header & Beacon-Spezifikation

Anstelle älterer APRS-ASCII-Data-Type-Identifier (DTIs) beginnt jedes FoxMesh-Paket mit einem einheitlichen *1-Byte-Binär-Header (`Frame Control`, `Byte 0`)*. Dies ermöglicht eine saubere Protokollversionierung, eindeutige Pakettyp-Erkennung sowie Prioritäts-Flags bei gleichzeitig exakter 4-Byte-Wortausrichtung nachfolgender 32-Bit-Felder.

== Gemeinsamer Frame-Control-Header (`Byte 0`)

#table(
  columns: (1.4fr, 2.0fr, 5.2fr),
  align: (center, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Bitbereich", "Feld", "Kodierung & Bedeutung")
  ),
  [Bits 7–6], [Protokollversion], [`00` (`0`) = FoxMesh v1.x-Protokollfamilie (Bits `01`–`11` reserviert für künftige Hauptversionen).],
  [Bits 5–3], [Pakettyp], [
    `000` (`0`) = *Beacon- / Telemetrie-Frame* (`0x00`) \
    `001` (`1`) = *Posten-Stempel-Frame (Checkpoint)* (`0x08`) \
    `010` (`2`) = *Posten-Bestätigung (Checkpoint ACK)* (`0x10`) \
    `011` (`3`) = *Fernsteuerungs- / Admin-Befehl* (`0x18`) \
    `100`–`111` = Reserviert für zukünftige Erweiterungen
  ],
  [Bits 2–0], [Frame-Flags / QoS], [
    `Bit 2`: Eil- / Notfall-Flag (`1` = hohe Priorität) \
    `Bits 1–0`: QoS-Stufe (`00` = Ohne Bestätigung, `01` = Single-Hop-ACK, `10` = Multi-Hop QoS 2)
  ]
)

== Aufbau des Beacon-Frames (Bytes 0–15)

Der Beacon-Frame kombiniert den binären `Frame Control`-Header mit einer menschenlesbaren Amateurfunk-Rufzeichenkennung (`OE3TKT-03`) zur einfachen Spektrumsüberwachung und Einhaltung der gesetzlichen Vorgaben.

#table(
  columns: (1.4fr, 2.2fr, 5fr),
  align: (center, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Offset", "Feld / Typ", "Spezifikation & Beschreibung")
  ),

  [Byte 0], [Frame Control \ `uint8_t`], [
    *Gemeinsamer Header:* Für reguläre v1.0-Beacon-Frames auf `0x00` gesetzt (`Version = 0`, `Typ = 000`, `Flags = 000`).
  ],

  [Bytes 1–6], [`"OE3TKT"` \ `char[6]` (ASCII)], [
    *Internationales Rufzeichen:* Bestehend aus 1–2 Zeichen Präfix, einer oder mehreren Ziffern und 1–3 Buchstaben Suffix. Strikt 6 Bytes breit; kürzere Rufzeichen werden rechts mit ASCII-Leerzeichen (`0x20`) aufgefüllt.
  ],

  [Byte 7], [`"-"` (`0x2D`) oder `"~"` (`0x7E`) \ `char`], [
    *Knotentyp-Trennzeichen:* Bindestrich (`-`) kennzeichnet einen aktiven Primärknoten; Tilde (`~`) kennzeichnet einen Backup- oder Hot-Standby-Knoten. Dient zugleich als visueller Trenner in Hex-/ASCII-Mitschnitten.
  ],

  [Bytes 8–9], [`"03"` oder `"S6"` \ `char[2]` (ASCII)], [
    *Stations-SSID-Kennung:* Zweistellige ASCII-Zeichenfolge zur Identifikation des Knotens. Unterstützt numerische IDs (`00`–`99`) oder alphanumerische Kennungen (z. B. `"S6"` für Sonderposten 6).
  ],

  [Byte 10], [Batteriestand \ `uint8_t`], [
    *Eigene Batteriekapazität:* Vorzeichenlose Ganzzahl für den Ladezustand von `0` bis `100` (%). Werte `> 100` signalisieren externe Netzversorgung oder aktiven Ladevorgang.
  ],

  [Byte 11], [Netzwerk-Flags \ `uint8_t`], [
    *Protokoll- & Routing-Flags:* Reserviert für Mesh-Hop-Steuerung und Netzwerkstatus-Bits. Sorgt dafür, dass Bytes 0–11 exakt 12 Bytes umfassen und der nachfolgende Zeitstempel auf einer 4-Byte-Wortgrenze liegt.
  ],

  [Bytes 12–15], [Zeitstempel (`nnnn`) \ `int32_t` (LE)], [
    *Wettkampf-Zeitstempel:* Vorzeichenbehafteter 32-Bit-Little-Endian-Integer mit den verstrichenen Millisekunden seit `00:00:00 UTC` des Wettkampftages. Alle offiziellen ARDF-Protokolle laufen strikt in *UTC* (z. B. $"UTC" = "MEZ" - 1"h"$, $"UTC" = "MESZ" - 2"h"$).
  ],

  [Bytes 16+], [Nachbartabelle \ `xRSq...` (5 B/Eintrag)], [
    *Gehörte Nachbarknoten:* Feld variabler Länge aus 5-Byte-Blöcken für direkt empfangene Mesh-Nachbarn.
  ]
)

== Block der gehörten Nachbarknoten (Bytes 16+)

Jeder gehörte Nachbar hängt ab Byte 16 einen festen *5-Byte-Block* (`xRSq`, wobei `x` 2 Bytes belegt) an:

#table(
  columns: (1.4fr, 2.2fr, 5fr),
  align: (center, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Relativer Offset", "Feld / Typ", "Spezifikation & Beschreibung")
  ),

  [+0 bis +1 \ (Bytes 16–17)], [Nachbar-SSID \ `char[2]` (ASCII)], [
    Zweistellige ASCII-Stationskennung entsprechend Bytes 8–9 des gehörten Nachbarn (z. B. `"03"` oder `"S6"`).
  ],

  [+2 \ (Byte 18)], [RSSI (`R`) \ `uint8_t`], [
    Empfangssignalstärke (RSSI) mit Offset $+164$:
    $"RSSI"_"dBm" = "Byte"_18 - 164$ \
    _Beispiel:_ `0x3A` ($58$) $-> 58 - 164 = -106 " dBm"$.
  ],

  [+3 \ (Byte 19)], [SNR (`S`) \ `int8_t`], [
    Signal-Rausch-Verhältnis (SNR), skaliert mit Faktor $4$:
    $"SNR"_"dB" = "Byte"_19 / 4,0$ \
    _Beispiel:_ `0x42` ($66$) $-> 66 / 4 = +16,5 " dB"$.
  ],

  [+4 \ (Byte 20)], [Status-Byte (`q`) \ `uint8_t`], [
    Bitgepackter Batteriezustand des Nachbarn sowie 30-Minuten-Verbindungsstabilitätszähler (siehe unten).
  ]
)

=== Bit-Belegung des Status-Bytes (`q`, Byte +4)

#table(
  columns: (1.4fr, 1.5fr, 5.7fr),
  align: (center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Bitbereich", "Wert / Bereich", "Definition")
  ),
  [Bits 7–6], [`00`], [*Normal:* Batteriespannung des Nachbarn im Sollbereich oder extern versorgt.],
  [Bits 7–6], [`01`], [*Niedrig (Low):* Batteriespannung niedrig; Wartung im Gelände empfohlen.],
  [Bits 7–6], [`10`], [*Kritisch (Critical):* Unmittelbare Abschaltgefahr.],
  [Bits 7–6], [`11`], [*Reserviert:* Reserviert für künftige Telemetrie-Flags.],
  [Bits 5–0], [`0` – `63`], [*Link-Stabilitätszähler:* Gleitender Zähler empfangener Baken dieses Nachbarn in den letzten 30 Minuten. Verbindungen mit Zähler $>= 3$ gelten als stabil; nach 30 Minuten Funkstille fällt der Wert auf `0` und der Eintrag verfällt.]
)

// ============================================================================
// ABSCHNITT 3: POSTENMELDUNGEN (CHECKPOINT MESSAGES)
// ============================================================================
= Postenmeldungen (Checkpoint Messages)

Stempelt ein Läufer einen Posten per RFID/NFC, erfasst der Postenknoten die Läufer-ID sowie den genauen Zeitstempel. Im nächsten zugewiesenen TDMA/CSMA-Zeitschlitz versendet der Knoten eine kompakte 11-Byte-Postenmeldung mit *QoS-2-Semantik* (garantierte Zustellung, Duplikaterkennung und deterministische Empfangsbestätigung).

== Byte-Layout des Posten-Frames (Bytes 0–10)

#table(
  columns: (1.4fr, 2.2fr, 5fr),
  align: (center, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Offset", "Feld / Typ", "Spezifikation & Beschreibung")
  ),

  [Byte 0], [Frame Control \ `uint8_t`], [
    *Gemeinsamer Header:* `0x0A` für QoS-2-Postenstempel (`Type = 001`, `QoS = 10`) oder `0x10` für Posten-ACK (`Type = 010`).
  ],

  [Bytes 1–2], [Quell-SSID (`pp`) \ `char[2]` (ASCII)], [
    Zweistellige ASCII-Kennung des meldenden Postenknotens.
  ],

  [Byte 3], [Routing & Ziel (`M`) \ `uint8_t`], [
    Bitgepackter Hop-Zähler (`Bits 7–5`) und Ziel-SSID (`Bits 4–0`, unterstützt bis zu 32 Zielknoten). Platziert den nachfolgenden Zeitstempel exakt auf Byte 4.
  ],

  [Bytes 4–7], [Zeitstempel (`zzzz`) \ `int32_t` (LE)], [
    *Stempelzeitpunkt:* Vorzeichenbehaftete 32-Bit-Little-Endian-Millisekunden seit `00:00:00 UTC`. An einer 4-Byte-Speichergrenze ausgerichtet für Zero-Copy-Zugriff auf dem ESP32.
  ],

  [Bytes 8–9], [Läufer-ID (`LL`) \ `uint16_t` (LE)], [
    *Startnummer:* Vorzeichenloser 16-Bit-Integer zur Identifikation des Teilnehmers (`0` bis `65535`). Intern aus der gelesenen RFID-UID zugeordnet.
  ],

  [Byte 10], [Erweiterte Hops (`H`) \ `uint8_t`], [
    *Mesh-Hop- & Trace-Feld:* Erfasst kumulierte Weiterleitungen (Relays) sowie zusätzliche Routing-Flags.
  ]
)

== Bit-Belegung von Routing & Ziel (`M`, Byte 3)

Da Empfangsbestätigungen eindeutig über den Pakettyp im `Frame Control`-Header (`010` in Byte 0) unterschieden werden, stehen in Byte 3 volle 5 Bit für die Zieladresse (`0`–`31`) zur Verfügung:

#table(
  columns: (1.4fr, 1.8fr, 5.4fr),
  align: (center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Bitbereich", "Feld", "Definition")
  ),
  [Bits 7–5], [Hop-Zähler (`0`–`7`)], [Wird bei direkter Erreichbarkeit des Ziels mit `0` initialisiert. Bei Weiterleitung über Relays oder ausbleibendem ACK nach 5 Minuten inkrementiert. Pakete oberhalb des Hop-Limits werden verworfen.],
  [Bits 4–0], [Ziel-SSID (`0`–`31`)], [5-Bit-Adresse des Zielknotens (typischerweise Ziel `00`, Start `01` oder Zuschauer-Anzeigegateways).]
)

== Bestätigungen (ACK), Wiederholungen & Deduplizierung

- *Bestätigungs-Frame (ACK):* Nach Empfang einer gültigen Postenmeldung sendet der Zielknoten einen identischen 11-Byte-Frame zurück, bei dem der Pakettyp im `Frame Control`-Header auf *`Checkpoint ACK` (`010`, Byte 0 = `0x10`)* gesetzt ist.
- *Rückpfad-Routing:* ACKs laufen exakt über den beim Hinweg aufgezeichneten Rückpfad zurück.
- *Wiederholungsstrategie:* Unbestätigte Frames werden bis zu einem konfigurierbaren Limit erneut ausgesendet (Standard: *4 Wiederholungen*).
- *Duplikatfilterung:* Relais- und Zielknoten filtern doppelte Pakete anhand des zusammengesetzten Schlüssels `(Quell-SSID, Läufer-ID, Zeitstempel)`.

// ============================================================================
// ABSCHNITT 4: TDMA-ZEITSCHLITZSTEUERUNG & ARDF-ZYKLUSSYNCHRONISATION
// ============================================================================
= TDMA-Zeitschlitzsteuerung & Zyklussynchronisation

Um Empfänger-Desensibilisierung, Spannungseinbrüche der Stromversorgung und Paketkollisionen während aktiver 80m- oder 2m-Peilsendungen zu verhindern, synchronisiert FoxMesh seinen LoRa-Medienzugriff direkt auf den *standardisierten 5-Minuten-ARDF-Fuchszyklus der IARU* ($300 "s"$ Superframe).

== Ausrichtung am 5-Minuten-ARDF-Zyklus

In einem klassischen IARU-Wettbewerb senden fünf Füchse (`Fuchs 1` bis `Fuchs 5`) nacheinander jeweils $60 "Sekunden"$ innerhalb eines wiederkehrenden $5"-Minuten"$ ($300 "s"$)-Zyklus. Jeder FoxMesh-Knoten berechnet seine aktuelle Zyklusposition aus seiner UTC-synchronisierten `timestamp_ms`-Uhr:

$ t_"Zyklus" = floor("timestamp_ms" / 1000) mod 300 quad ["Sekunden"] $

- *TX-Sendesperre (Fuchsknoten):* Ein dem Fuchs $k in {1..5}$ zugeordneter Knoten darf während seines aktiven $60 "s"$-ARDF-Sendefensters keinerlei LoRa-Frames aussenden:
  $ 60(k - 1) <= t_"Zyklus" < 60k $
- *Beacon-Fenster:* Jeder Fuchs sendet seinen periodischen *Beacon-Frame* in den ersten $5 "Sekunden"$ jener Minute, die unmittelbar _auf_ sein eigenes ARDF-Sendefenster folgt (wenn die Endstufe ruht und sich die Batteriespannung nach $3 "s"$ stabilisiert hat).

=== 5-Minuten-Superframe-Zeitplan (Füchse 1–5 + Ziel/Start)

#table(
  columns: (1.6fr, 2.2fr, 2.2fr, 3fr),
  align: (center, center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Zyklusfenster", "Aktiver ARDF-Fuchs", "LoRa-TX gesperrt", "Geplante FoxMesh-Aktivität")
  ),

  [`000–059 s` \ (Minute 1)], [*Fuchs 1* (`MOE`)], [Fuchs 1], [
    *Fuchs 5* sendet Beacon (`003–004 s`). \
    Posten 2–5 & Ziel tauschen Stempel/ACKs aus.
  ],
  [`060–119 s` \ (Minute 2)], [*Fuchs 2* (`MOI`)], [Fuchs 2], [
    *Fuchs 1* sendet Beacon (`063–064 s`). \
    Posten 1, 3–5 & Ziel tauschen Stempel/ACKs aus.
  ],
  [`120–179 s` \ (Minute 3)], [*Fuchs 3* (`MOS`)], [Fuchs 3], [
    *Fuchs 2* sendet Beacon (`123–124 s`). \
    Posten 1–2, 4–5 & Ziel tauschen Stempel/ACKs aus.
  ],
  [`180–239 s` \ (Minute 4)], [*Fuchs 4* (`MOH`)], [Fuchs 4], [
    *Fuchs 3* sendet Beacon (`183–184 s`). \
    Posten 1–3, 5 & Ziel tauschen Stempel/ACKs aus.
  ],
  [`240–299 s` \ (Minute 5)], [*Fuchs 5* (`MO5`)], [Fuchs 5], [
    *Fuchs 4* sendet Beacon (`243–244 s`). \
    Posten 1–4 & Ziel tauschen Stempel/ACKs aus.
  ]
)

== Sub-Slotting innerhalb einer Sekunde & Kollisionsvermeidung

Außerhalb des 60-sekündigen ARDF-Sendeverbots werden ausgehende *Postenmeldungen* und *ACKs* über deterministische *1-Sekunden-TDMA-Frames* geplant, die in *vier $250 "ms"$-Sub-Slots* unterteilt sind:

- *Sub-Slot-Dauer ($250 "ms"$):* Bietet Platz für ein `SF9 / 125 kHz`-Posten- oder ACK-Paket (`144,4 ms` Time-on-Air) zuzüglich $105,6 "ms"$ Schutzzeit (Guard Time) für Transceiver-Umschaltung (`TX` $<->$ `RX`) und Uhrendrift-Toleranz.

- *Deterministische Slot-Zuweisung:* Um gleichzeitige Aussendungen zu verhindern, wenn mehrere Läufer innerhalb derselben Sekunde verschiedene Posten stempeln, berechnet jeder Knoten seinen zulässigen Sende-Sub-Slot $S in {0, 1, 2, 3}$ aus seiner numerischen SSID und der aktuellen UTC-Sekunde $t_"Sek"$:

$ S = ("SSID"_"num" + t_"Sek") mod 4 $

=== Visuelles TDMA-Zeitdiagramm & QoS-2-Zustandsmaschine

#block(breakable: false, width: 100%)[
  #text(font: sans-font, size: 9pt, weight: "bold", fill: brand-dark)[1. 5-Minuten-ARDF-Superframe & 1-Sekunden-Sub-Slot-Detailansicht]
  #v(4pt)
  #rect(width: 100%, stroke: 0.5pt + border-gray, fill: brand-gray.lighten(40%), radius: 4pt, inset: 10pt)[
    #set text(font: sans-font, size: 7.5pt)
    // 5-Minuten-Superframe-Balken
    *300 s klassischer IARU-Zyklus (Fuchs 1 – Fuchs 5):*
    #v(3pt)
    #grid(
      columns: (1fr, 1fr, 1fr, 1fr, 1fr),
      gutter: 3pt,
      ..range(1, 6).map(i => {
        let start = (i - 1) * 60
        let end = i * 60 - 1
        rect(width: 100%, fill: white, stroke: 0.6pt + border-gray, radius: 3pt, inset: 5pt)[
          *Fuchs #i* (#start–#end#h(0.14em)s) \
          #text(fill: brand-orange, weight: "bold")[TX-Sperre (60#h(0.14em)s)] \
          #text(fill: rgb("#1e6b52"))[Folgemin. +3..4#h(0.14em)s: Beacon]
        ]
      })
    )
    #v(8pt)
    // 1-Sekunden-Intra-Slot-Detailansicht
    *1-Sekunden-TDMA-Frame (4 × 250 ms deterministische Sub-Slots):*
    #v(3pt)
    #grid(
      columns: (1fr, 1fr, 1fr, 1fr),
      gutter: 4pt,
      ..range(0, 4).map(s => {
        let t0 = s * 250
        let t1 = (s + 1) * 250
        rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 5pt)[
          *Sub-Slot #s* (#t0–#t1#h(0.14em)ms) \
          #box(width: 58%, height: 7pt, fill: brand-orange, radius: 1pt)
          #box(width: 38%, height: 7pt, fill: border-gray, radius: 1pt) \
          #text(size: 6.8pt)[`144,4 ms` ToA | `105,6 ms` Guard]
        ]
      })
    )
  ]
]

#v(8pt)

#block(breakable: false, width: 100%)[
  #text(font: sans-font, size: 9pt, weight: "bold", fill: brand-dark)[2. QoS-2-Übertragungs-Zustandsmaschine für Postenstempel]
  #v(4pt)
  #rect(width: 100%, stroke: 0.5pt + border-gray, fill: brand-gray.lighten(40%), radius: 4pt, inset: 10pt)[
    #set text(font: sans-font, size: 7.5pt, weight: "bold")
    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
      gutter: 4pt,
      align: center + horizon,
      rect(width: 100%, fill: white, stroke: 0.8pt + brand-dark, radius: 3pt, inset: 6pt)[
        RFID-STEMPEL \ #text(weight: "regular", size: 6.8pt)[Paket einreihen]
      ],
      [→],
      rect(width: 100%, fill: white, stroke: 0.8pt + brand-orange, radius: 3pt, inset: 6pt)[
        WAIT_SLOT \ #text(weight: "regular", size: 6.8pt)[Sperre & Slot $S$ prüfen]
      ],
      [→],
      rect(width: 100%, fill: brand-orange.lighten(85%), stroke: 0.8pt + brand-orange, radius: 3pt, inset: 6pt)[
        TX & WAIT_ACK \ #text(weight: "regular", size: 6.8pt)[Retry ≤ 4× bei Timeout]
      ],
      [→],
      rect(width: 100%, fill: rgb("#1e6b52").lighten(85%), stroke: 0.8pt + rgb("#1e6b52"), radius: 3pt, inset: 6pt)[
        ZUGESTELLT \ #text(weight: "regular", size: 6.8pt)[ACK (`0x10`) bestätigt]
      ]
    )
  ]
]

#v(6pt)

#callout("Anpassung für Sprint- & Dauerbaken-Wettbewerbe", accent: rgb("#1e6b52"))[
  Für *ARDF-Sprint*-Bewerbe (bei denen Füchse in einem $12 "s"$-Takt innerhalb eines $60 "s"$-Superframes senden) wird der Superframe-Modulo auf `60` Sekunden gesetzt und die identische TX-Sendesperre angewendet:
  $ 12(k - 1) <= (t_"Sek" mod 60) < 12k $
  Kontinuierliche *Bakensender / Zielstationen* ohne Sendepausen verwenden Channel Activity Detection (CAD) mit zufälligem $250 "ms"$-Slot-Backoff.
]

// ============================================================================
// ABSCHNITT 5: HARDWARE-OPTIMIERUNG & C++-REFERENZIMPLEMENTIERUNG
// ============================================================================
= ESP32- & LoRa-Hardware-Optimierung

== Speicherausrichtung (Memory Alignment) & HF-Sendezeit-Architektur

Auf 32-Bit-Little-Endian-Mikrocontrollern (*ESP32 Xtensa LX6/LX7* und *ESP32-C3/C6 RISC-V*) führt das Lesen einer 32-Bit-Ganzzahl (`int32_t`) von einer nicht durch 4 teilbaren Speicheradresse zu mehrzyklischen Strafzeiten beim Speicherzugriff oder zu `LoadStoreAlignmentCause`-Ausnahmen.

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  callout("Zero-Copy-Pointer-Casting", accent: rgb("#1e6b52"))[
    Durch die Platzierung von `timestamp_ms` an *Byte 12* (Beacon) und *Byte 4* (Posten) liegen beide 32-Bit-Zeitstempel exakt auf 4-Byte-Wortgrenzen – dies erlaubt direktes Struct-Casting aus dem LoRa-RX-Puffer ohne `memcpy()`.
  ],
  callout("Null Padding-Overhead", accent: brand-orange)[
    Die Speicherausrichtung wird rein durch die Reihenfolge der Felder erreicht, ohne künstliche `0x00`-Füllbytes einzufügen – das minimiert LoRa-Time-on-Air (ToA), Stromverbrauch und Kollisionswahrscheinlichkeit.
  ]
)

=== 32-Bit-Wortausrichtungs-Übersicht

#table(
  columns: (1.5fr, 1fr, 1fr, 1fr, 1fr),
  align: center,
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else if (y == 4 or y == 6) and x > 0 { brand-orange.lighten(85%) } else { none },

  table.header(
    ..header-cells("Wort-Offset", "Byte +0", "Byte +1", "Byte +2", "Byte +3")
  ),
  [*Beacon `0x00`*], [`FrameCtrl`], [`Callsign`], [`Callsign`], [`Callsign`],
  [*Beacon `0x04`*], [`Callsign`], [`Callsign`], [`Callsign`], [`'-'` / `'~'`],
  [*Beacon `0x08`*], [`SSID`], [`SSID`], [`Battery`], [`NetFlags`],
  [*Beacon `0x0C`*], table.cell(colspan: 4)[*`int32_t timestamp_ms` (Bytes 12–15, 32-Bit-ausgerichtet)*],
  [*Posten `0x00`*], [`FrameCtrl`], [`SSID`], [`SSID`], [`Target (M)`],
  [*Posten `0x04`*], table.cell(colspan: 4)[*`int32_t timestamp_ms` (Bytes 4–7, 32-Bit-ausgerichtet)*],
  [*Posten `0x08`*], table.cell(colspan: 2)[`uint16_t runner_id` (Bytes 8–9)], [`HopCount`], [_Frame-Ende_],
)

== Vollständige C++-Referenzimplementierung (ESP-IDF / Arduino)

```cpp
#include <Arduino.h>
#include <RadioLib.h>
#include <stdint.h>

// ============================================================================
// 1. FoxMesh HF- & TDMA-Konstanten (Österreich 70-cm-Amateurfunkband)
// ============================================================================
constexpr float    FOXMESH_FREQ_MHZ     = 434.850f;
constexpr float    FOXMESH_BW_KHZ       = 125.0f;
constexpr uint8_t  FOXMESH_SF           = 9;
constexpr uint8_t  FOXMESH_CR           = 5;     // Coding Rate 4/5 (optional 7 für 4/7 in gestörter Umgebung)
constexpr uint8_t  FOXMESH_SYNC_WORD    = 0x42;  // SX126x Hardware-Reg.: 0x4424
constexpr int8_t   FOXMESH_TX_POWER     = 17;    // +17 dBm (~50 mW)
constexpr uint16_t FOXMESH_PREAMBLE     = 8;
constexpr uint8_t  FOXMESH_PROTO_VER    = 0;     // 0 = v1.x-Protokollfamilie

constexpr uint32_t ARDF_CLASSIC_CYCLE_S = 300;   // 5 Minuten (5 Füchse x 60 s)
constexpr uint32_t ARDF_FOX_WINDOW_S    = 60;    // 1 Minute pro Fuchs
constexpr uint32_t TDMA_SUBSLOTS        = 4;     // 4 x 250-ms-Slots pro Sekunde

// ============================================================================
// 2. Frame-Control-Header & Zero-Copy-speicherausgerichtete Paketstrukturen
// ============================================================================
enum class FoxPacketType : uint8_t {
    BEACON     = 0x00,
    CHECKPOINT = 0x01,
    ACK        = 0x02,
    COMMAND    = 0x03,
};

constexpr uint8_t makeFrameCtrl(FoxPacketType type, uint8_t flags = 0, uint8_t ver = FOXMESH_PROTO_VER) {
    return ((ver & 0x03) << 6) | ((static_cast<uint8_t>(type) & 0x07) << 3) | (flags & 0x07);
}

inline uint8_t getProtoVersion(uint8_t frame_ctrl) {
    return (frame_ctrl >> 6) & 0x03;
}

inline FoxPacketType getPacketType(uint8_t frame_ctrl) {
    return static_cast<FoxPacketType>((frame_ctrl >> 3) & 0x07);
}

#pragma pack(push, 1)

struct NeighborEntry {
    char ssid[2];           // +0..1: Nachbar-SSID (z. B. "03")
    uint8_t rssi_offset;    // +2:    RSSI + 164
    int8_t snr_x4;          // +3:    SNR * 4
    uint8_t status_q;       // +4:    Bits 7-6: Batterie | Bits 5-0: 30m-Empfangszähler
};

struct BeaconPacket {
    uint8_t frame_ctrl;             // Offset 0:  Ver[7:6] | Type[5:3]=0 | Flags[2:0]
    char callsign[6];               // Offset 1:  Rufzeichen mit Leerzeichen aufgefüllt ("OE3TKT")
    char separator;                 // Offset 7:  '-' (Primär) oder '~' (Standby)
    char ssid[2];                   // Offset 8:  Stations-SSID (z. B. "03")
    uint8_t battery;                // Offset 10: 0-100% (>100 = Laden/Netzbetrieb)
    uint8_t net_flags;              // Offset 11: Protokoll- & Routing-Steuerflags
    int32_t timestamp_ms;           // Offset 12: 4-BYTE-AUSGERICHTET UTC-ms seit 00:00
    NeighborEntry neighbors[];      // Offset 16+: Variable Nachbarblöcke (je 5 Bytes)
};

struct CheckpointPacket {
    uint8_t frame_ctrl;     // Offset 0:  Ver[7:6] | Type[5:3]=1 oder 2 | Flags[2:0]
    char ssid[2];           // Offset 1:  Meldende Posten-SSID (z. B. "04")
    uint8_t routing_target; // Offset 3:  Bits 7-5: Hops | Bits 4-0: Ziel-SSID (0..31)
    int32_t timestamp_ms;   // Offset 4:  4-BYTE-AUSGERICHTET UTC-ms seit 00:00
    uint16_t runner_id;     // Offset 8:  Läufer-ID (0..65535)
    uint8_t hop_count;      // Offset 10: Erweiterter Hop-Zähler / Routing-Trace
};

#pragma pack(pop)

static_assert(offsetof(BeaconPacket, timestamp_ms) % 4 == 0, "Beacon-Zeitstempel nicht 4-Byte-ausgerichtet!");
static_assert(offsetof(CheckpointPacket, timestamp_ms) % 4 == 0, "Posten-Zeitstempel nicht 4-Byte-ausgerichtet!");

// ============================================================================
// 3. Funkmodul-Initialisierung & TDMA-Slot-Scheduler
// ============================================================================
bool initFoxMeshRadio(SX1262& radio) {
    int state = radio.begin(
        FOXMESH_FREQ_MHZ,
        FOXMESH_BW_KHZ,
        FOXMESH_SF,
        FOXMESH_CR,
        FOXMESH_SYNC_WORD,
        FOXMESH_TX_POWER,
        FOXMESH_PREAMBLE
    );
    if (state != RADIOLIB_ERR_NONE) {
        Serial.printf("[ERR] SX1262 Initialisierung fehlgeschlagen (Code %d)\n", state);
        return false;
    }
    radio.setCRC(true);
    return true;
}

struct TxScheduleState {
    bool canTransmitNow;
    bool isBeaconSlot;
};

TxScheduleState evaluateTdmaSlot(int32_t utc_ms, uint8_t fox_index, uint8_t numeric_ssid) {
    uint32_t total_sec = static_cast<uint32_t>(utc_ms / 1000);
    uint32_t ms_in_sec = static_cast<uint32_t>(utc_ms % 1000);
    uint32_t cycle_sec = total_sec % ARDF_CLASSIC_CYCLE_S;

    // 1. Strikte TX-Sendesperre, während der lokale 80m/2m-Fuchs sendet
    if (fox_index >= 1 && fox_index <= 5) {
        uint32_t inhibit_start = (fox_index - 1) * ARDF_FOX_WINDOW_S;
        uint32_t inhibit_end   = inhibit_start + ARDF_FOX_WINDOW_S;
        if (cycle_sec >= inhibit_start && cycle_sec < inhibit_end) {
            return {false, false};
        }
    }

    // 2. Aktiven 250-ms-Sub-Slot bestimmen (0..3)
    uint8_t active_subslot = ms_in_sec / 250;
    uint8_t my_subslot     = (numeric_ssid + total_sec) % TDMA_SUBSLOTS;
    bool in_slot_window    = (active_subslot == my_subslot) && ((ms_in_sec % 250) < 30);

    // 3. Dediziertes Beacon-Fenster: erste 5 s direkt nach der Sendeminute dieses Fuchses
    bool beacon_window = false;
    if (fox_index >= 1 && fox_index <= 5) {
        uint32_t beacon_start = ((fox_index * ARDF_FOX_WINDOW_S) + 3) % ARDF_CLASSIC_CYCLE_S;
        beacon_window = (cycle_sec >= beacon_start) && (cycle_sec < beacon_start + 2);
    }

    return {in_slot_window, in_slot_window && beacon_window};
}

// ============================================================================
// 4. Zero-Copy-Paketparser für eingehende LoRa-Frames
// ============================================================================
void processIncomingLoRa(const uint8_t *rxBuffer, size_t packetLength) {
    if (packetLength < 1) return;

    uint8_t frameCtrl = rxBuffer[0];
    if (getProtoVersion(frameCtrl) != FOXMESH_PROTO_VER) {
        Serial.printf("[WARN] Nicht unterstützte Protokollversion: %u\n", getProtoVersion(frameCtrl));
        return;
    }

    switch (getPacketType(frameCtrl)) {
        case FoxPacketType::CHECKPOINT:
        case FoxPacketType::ACK: {
            if (packetLength < sizeof(CheckpointPacket)) return;
            const auto *cp = reinterpret_cast<const CheckpointPacket *>(rxBuffer);

            bool isAck     = (getPacketType(cp->frame_ctrl) == FoxPacketType::ACK);
            uint8_t target = cp->routing_target & 0x1F;

            Serial.printf("[CP] Läufer %u | Zeit: %ld ms | Ziel: %u | ACK: %d\n",
                          cp->runner_id, (long)cp->timestamp_ms, target, isAck);
            break;
        }
        case FoxPacketType::BEACON: {
            if (packetLength < sizeof(BeaconPacket)) return;
            const auto *beacon = reinterpret_cast<const BeaconPacket *>(rxBuffer);

            Serial.printf("[BCN] %.6s%c%.2s | Bat: %u%% | Zeit: %ld ms\n",
                          beacon->callsign, beacon->separator, beacon->ssid,
                          beacon->battery, (long)beacon->timestamp_ms);
            break;
        }
        default:
            Serial.printf("[WARN] Unbekanntes FrameCtrl: 0x%02X\n", frameCtrl);
            break;
    }
}
```
//----------------------------------------------------------------------------
// 5. ANHANG A: Abkürzungsverzeichnis
//----------------------------------------------------------------------------
#pagebreak()
#set heading(numbering: none)
#show table: set block(breakable: true)

= Anhang A: Abkürzungsverzeichnis

#table(
  columns: (1.5fr, 3fr, 4.5fr),
  align: (left, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Akronym", "Vollständiger Begriff", "Beschreibung & FoxMesh-Kontext")
  ),

  [*ACK*], [Acknowledgment], [Bestätigungs-Frame (`0x10`), den der Zielknoten nach Empfang eines Postenstempels zurücksendet.],
  [*AFV*], [Amateurfunkverordnung], [Österreichische Verordnung, die Rufzeichenkennung und das Verbot verschlüsselter Aussendungen regelt.],
  [*APRS*], [Automatic Packet Reporting System], [Digitales Amateurfunk-Übertragungsprotokoll (z. B. LoRa-APRS auf `433,775 MHz`).],
  [*ARDF*], [Amateur Radio Direction Finding], [Wettkampfsportart Amateurfunkpeilen („Fuchsjagd“).],
  [*ASCII*], [American Standard Code for Information Interchange], [Zeichenkodierung für Rufzeichen und Stations-SSIDs.],
  [*BW*], [Bandwidth], [LoRa-Kanalbandbreite (Standard: `125 kHz`).],
  [*CAD*], [Channel Activity Detection], [LoRa-Transceiver-Funktion zur Kanalbelegungserkennung (Listen-Before-Talk) für Kollisionsvermeidung.],
  [*CET / CEST*], [Central European (Summer) Time], [Mitteleuropäische Zeit / Sommerzeit (`MEZ = UTC+1 h` / `MESZ = UTC+2 h`).],
  [*CR*], [Coding Rate], [Rate der Vorwärtsfehlerkorrektur bei der LoRa-Modulation (Standard: `4/5`, optional: `4/7`).],
  [*CRC*], [Cyclic Redundancy Check], [Hardwareseitige 16-Bit-Payload-Prüfsumme zur Erkennung von Übertragungsfehlern.],
  [*CSMA*], [Carrier Sense Multiple Access], [Medienzugriffsverfahren, das vor dem Senden auf Kanalaktivität prüft.],
  [*CSS*], [Chirp Spread Spectrum], [LoRa-Modulationsverfahren auf Bitübertragungsebene mittels breitbandiger Frequenz-Chirps.],
  [*DTI*], [Data Type Identifier], [Älteres APRS-ASCII-Pakettyp-Präfix, das in FoxMesh durch den 1-Byte-`Frame Control`-Header ersetzt wird.],
  [*ERP*], [Effective Radiated Power], [Effektive Strahlungsleistung einer Antenne.],
  [*ESP-IDF*], [Espressif IoT Development Framework], [Offizielles Software-Entwicklungs-Framework für ESP32-Mikrocontroller.],
  [*GPS*], [Global Positioning System], [Satellitennavigationssystem als optionale Referenzquelle für die UTC-Zeitsynchronisation.],
  [*IARU*], [International Amateur Radio Union], [Internationale Amateurfunk-Union; definiert Bandpläne der Region 1 sowie den 5-Minuten-ARDF-Zyklus.],
  [*IP*], [Internet Protocol], [Vermittlungsschicht-Protokoll, auf das in FoxMesh zur Vermeidung von Paket-Header-Overhead verzichtet wird.],
  [*ISM / SRD*], [Industrial, Scientific & Medical / Short Range Devices], [Bewilligungsfreies Frequenzsegment (`433,050–434,790 MHz`) direkt unterhalb von FoxMesh.],
  [*LE*], [Little-Endian], [Byte-Reihenfolge, bei der das niederwertigste Byte an der kleinsten Speicheradresse abgelegt wird.],
  [*LoRa*], [Long Range], [Chirp-Spread-Spectrum-Funkmodulation für stromsparende Weitbereichsverbindungen.],
  [*LoRaWAN*], [Long Range Wide Area Network], [Standardisiertes LPWAN-Protokoll (über Sync-Word `0x34` isoliert).],
  [*LPWAN*], [Low-Power Wide-Area Network], [Energiesparendes Weitbereichs-Funknetzwerk (z. B. TTN, Helium).],
  [*MAC*], [Medium Access Control], [Teilschicht der Schicht 2 für TDMA-Sub-Slots und die 5-Minuten-ARDF-Sendesperren.],
  [*MCU*], [Microcontroller Unit], [Eingebetteter Mikrocontroller zur Ausführung der Knoten-Firmware (ESP32 Xtensa / RISC-V).],
  [*NFC / RFID*], [Near Field Communication / Radio-Frequency Identification], [Kontaktlose Stempeltechnik für Läufer an den ARDF-Posten.],
  [*OSI*], [Open Systems Interconnection], [7-Schichten-Referenzmodell für Netzwerke zur Strukturierung des FoxMesh-Protokollstapels.],
  [*ÖVSV*], [Österreichischer Versuchssenderverband], [Österreichischer Amateurfunkverband und nationales IARU-Mitglied.],
  [*PA*], [Power Amplifier], [HF-Leistungsendstufe des 80m/2m-ARDF-Peilsenders.],
  [*PHY*], [Physical Layer], [Schicht 1 des OSI-Modells für die physische LoRa-Funkübertragung und Sync-Word-Filterung.],
  [*QoS*], [Quality of Service], [Dienstgütestufe (`QoS 2` garantiert deterministische, duplikatfreie Postenzustellung).],
  [*RF*], [Radio Frequency], [Hochfrequenz-Funkwellen für Kommunikation und Funkpeilung.],
  [*RSSI*], [Received Signal Strength Indicator], [Empfangssignalstärke eines LoRa-Pakets in `dBm`.],
  [*RX / TX*], [Receive / Transmit], [Empfangs- bzw. Sendebetrieb des Funk-Transceivers.],
  [*SF*], [Spreading Factor], [LoRa-Spreizfaktor als Kompromiss zwischen Reichweite und Sendezeit (Standard: `SF9`).],
  [*SNR*], [Signal-to-Noise Ratio], [Signal-Rausch-Verhältnis in `dB`.],
  [*SSID*], [Secondary Station Identifier], [Zweistellige Stations-Unterkennung eines Knotens (z. B. `"03"` oder `"S6"`).],
  [*TDMA*], [Time Division Multiple Access], [Deterministisches Zeitmultiplexverfahren (`4 × 250 ms` Sub-Slots pro Sekunde).],
  [*ToA*], [Time-on-Air], [Gesamte Belegungsdauer eines LoRa-Pakets auf dem Funkkanal (in `ms`).],
  [*TTN*], [The Things Network], [Weltweites kollaboratives LoRaWAN-Netzwerk.],
  [*UDP*], [User Datagram Protocol], [Verbindungsloses Transportprotokoll; in FoxMesh durch eigenes `QoS 2`-Framing ersetzt.],
  [*UID*], [Unique Identifier], [Eindeutige Hardware-Seriennummer eines RFID/NFC-Läuferchips.],
  [*UTC*], [Coordinated Universal Time], [Koordinierte Weltzeit; verbindlicher Zeitstandard für alle FoxMesh-Zeitstempel und Wettkampfprotokolle.]
)
