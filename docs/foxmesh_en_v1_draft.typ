// ============================================================================
// FoxMesh Protocol v1.0-DRAFT — Official Technical Reference Manual (English)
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
  title: "FoxMesh Protocol v1.0 (Draft) — Technical Specification & Manual",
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
        align(left)[*FoxMesh Protocol v1.0-DRAFT* — ARDF Mesh Spec],
        align(right)[Page #counter(page).display("1 of 1", both: true)]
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

// Typography Setup
#set text(font: "Libertinus Serif", lang: "en", size: 10.5pt, fill: brand-dark)
#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.1")

// Prevent awkward page splits across tables, cells, and headings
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

// Inline Code & Code Block Styling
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

// Helper Functions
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
// HEADER BANNER (Fox + ARDF Prism Logo)
// ============================================================================
#place(top + left, dy: -2.1cm)[
  #grid(
    columns: (54pt, 1fr, auto),
    gutter: 14pt,
    align: horizon,
    // ARDF Control Flag (Orange/White Triangle) + Stylized Fox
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
          (0pt, 0pt),    // Left ear tip
          (7pt, 7pt),    // Top crown
          (14pt, 0pt),   // Right ear tip
          (14pt, 11pt),  // Right cheek
          (7pt, 18pt),   // Snout tip
          (0pt, 11pt)    // Left cheek
        )
      ]
    ],
    [
      #text(font: sans-font, size: 24pt, weight: "bold", tracking: 0.5pt, fill: brand-dark)[FoxMesh] \
      #v(-6pt)
      #text(font: sans-font, size: 10pt, weight: "semibold", fill: brand-orange)[
        Amateur Radio Direction Finding (ARDF) Mesh Protocol
      ]
    ],
    align(right)[
      #rect(fill: brand-gray, stroke: 0.5pt + border-gray, radius: 4pt, inset: 8pt)[
        #set text(font: sans-font, size: 8.5pt)
        *Status:* #text(fill: brand-orange, weight: "bold")[DRAFT] \
        *Version:* 1.0 \
        *Frequency:* 434.850 MHz \
        *Sync Word:* 0x42
      ]
    ]
  )
]

#v(0.75cm)

#callout("Draft Specification & Binding Notice")[
  *Working Draft (v1.0-DRAFT):* This specification is currently under active development and has not yet been frozen for public release. \
  This document is the binding English specification. In case of doubt or translation discrepancies, the English text shall prevail. \
  #link("foxmesh_de_v1_draft.pdf")[_Deutsche Version anzeigen (foxmesh_de_v1_draft.pdf)_]
]

#v(0.5em)
#outline(title: [Table of Contents], indent: auto, depth: 3)

// ============================================================================
// SECTION 1: SYSTEM ARCHITECTURE & RF PHYSICAL LAYER
// ============================================================================
= System Architecture & RF Physical Layer

FoxMesh is a lightweight, low-power LoRa mesh protocol engineered for *Amateur Radio Direction Finding (ARDF)* competitions. It combines human-readable amateur radio callsign identification with strictly 32-bit word-aligned binary payloads optimized for zero-copy execution on ESP32 microcontrollers.

== Protocol Layer Architecture & On-Air Encapsulation

FoxMesh implements a streamlined embedded protocol stack mapped to the OSI reference model, eliminating IP/UDP overhead while preserving strict hardware isolation and multi-hop reliability.

#block(breakable: false, width: 100%)[
  #text(font: sans-font, size: 9pt, weight: "bold", fill: brand-dark)[A) On-Air LoRa Physical Frame & Layer Encapsulation (Checkpoint Example)]
  #v(4pt)
  #rect(width: 100%, stroke: 0.5pt + border-gray, fill: brand-gray.lighten(40%), radius: 4pt, inset: 10pt)[
    #set text(font: sans-font, size: 7.5pt)
    *Layer 1 — Semtech LoRa PHY Frame (`434.850 MHz`, `SF9`, `BW 125 kHz`, `CR 4/5`):*
    #v(3pt)
    #grid(
      columns: (1.3fr, 1.3fr, 1.5fr, 4.4fr, 1.3fr),
      gutter: 3pt,
      align: center,
      rect(width: 100%, fill: white, stroke: 0.6pt + border-gray, radius: 3pt, inset: 5pt)[
        *Preamble* \ #text(size: 6.8pt)[`8 Symbols`]
      ],
      rect(width: 100%, fill: brand-orange.lighten(85%), stroke: 0.8pt + brand-orange, radius: 3pt, inset: 5pt)[
        *Sync Word* \ #text(size: 6.8pt)[`0x42` (`2 Sym`)]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + border-gray, radius: 3pt, inset: 5pt)[
        *PHY Header* \ #text(size: 6.8pt)[Explicit (`2 B`)]
      ],
      rect(width: 100%, fill: rgb("#1e6b52").lighten(88%), stroke: 0.8pt + rgb("#1e6b52"), radius: 3pt, inset: 5pt)[
        *PHY Payload (FoxMesh Frame)* \ #text(size: 6.8pt)[`11 Bytes` (Checkpoint) / `16+5n Bytes` (Beacon)]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + border-gray, radius: 3pt, inset: 5pt)[
        *HW CRC* \ #text(size: 6.8pt)[`16-Bit` (`2 B`)]
      ]
    )

    #v(8pt)
    *Inside the 11-Byte PHY Payload (Layers 2 to 7):*
    #v(3pt)
    #grid(
      columns: (1.5fr, 1.6fr, 1.8fr, 2.5fr, 1.8fr, 1.2fr),
      gutter: 3pt,
      align: center,
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Byte 0* \ `FrameCtrl` \ #text(size: 6.5pt, fill: brand-orange)[L2/L4 Header]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Bytes 1–2* \ `Src SSID` \ #text(size: 6.5pt, fill: brand-orange)[L2 Address]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Byte 3* \ `Target (M)` \ #text(size: 6.5pt, fill: rgb("#1e6b52"))[L3 Routing]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Bytes 4–7* \ `timestamp_ms` \ #text(size: 6.5pt, fill: luma(90))[L7 ARDF Data]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Bytes 8–9* \ `runner_id` \ #text(size: 6.5pt, fill: luma(90))[L7 Athlete ID]
      ],
      rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 4pt)[
        *Byte 10* \ `HopCount` \ #text(size: 6.5pt, fill: rgb("#1e6b52"))[L3 Trace]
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
    ..header-cells("OSI Layer", "FoxMesh Sub-Layer", "Responsibilities & Protocol Mechanisms")
  ),

  [*Layer 1 (Physical)*], [LoRa CSS Radio (`SX126x/127x`)], [
    Modulates chirp spread spectrum frames at `434.850 MHz` (`SF9`, `125 kHz`). Hardware Sync Word (`0x42`) and 16-bit payload CRC reject foreign traffic before waking the MCU.
  ],
  [*Layer 2 (Data Link)*], [TDMA MAC & Framing], [
    Enforces 5-minute ARDF fox TX-inhibit windows and $"250" "ms"}$ deterministic sub-slots. Prefixes every frame with the 1-byte `Frame Control` header and 2-byte ASCII `SSID`.
  ],
  [*Layer 3 (Network)*], [Mesh Routing & Hop Control], [
    Routes packets toward destination SSIDs (`0..31` in Byte `M`), increments hop counters (`0..7`), drops loops, and discovers active neighbors via Beacon `xRSq` tables.
  ],
  [*Layer 4 (Transport)*], [QoS 2 Reliability Engine], [
    Provides end-to-end delivery guarantees via `Checkpoint ACK` (`0x10`) frames, configurable retransmission timers (default: 4 retries), and tuple-based deduplication.
  ],
  [*Layer 7 (Application)*], [ARDF Telemetry & Compliance], [
    Encodes RFID/NFC control punches (`runner_id`, UTC `timestamp_ms`), battery health, and periodic amateur radio callsign broadcasts (`OE3TKT`).
  ]
)


== Automatic Stations at ARDF Transmitting Facilities (Foxes)

Each ARDF transmitter node ("Fox") regularly broadcasts its station identifier and telemetry payload over the LoRa mesh channel:

- *Transmission Scheduling:* Telemetry broadcasts occur during silent intervals when the fox is not actively transmitting on the 80m or 2m direction-finding bands, preventing RF interference and supply voltage sag.
- *Time Synchronization:* Broadcast timestamps allow adjacent mesh nodes to discipline their local clocks without requiring continuous GPS lock.
- *Regulatory Identification:* Regular broadcasts fulfill amateur radio identification requirements using the call sign of the competition organizer or host station (e.g., _OE3TKT_).

== LoRa Physical Layer, Frequency Plan & RF Budget

FoxMesh operates in the *70 cm Amateur Radio Band* at *434.850 MHz* using a dedicated *LoRa Sync Word of `0x42`* to isolate ARDF competition traffic from ISM devices, CubeSats, and general-purpose amateur meshes.

=== Binding RF Configuration (Austria / IARU Region 1)

#table(
  columns: (2.2fr, 2.2fr, 4.6fr),
  align: (left, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Parameter", "Binding Value", "Engineering & Regulatory Rationale")
  ),

  [Center Frequency], [`434.850 MHz`], [
    Located inside Austria's primary 70 cm amateur allocation (`430.000–439.100 MHz`) immediately above the `433.050–434.790 MHz` ISM/SRD band, avoiding LoRa-APRS (`433.775 MHz`) and MeshCom (`433.175 MHz`).
  ],
  [LoRa Sync Word], [`0x42` (SX126x: `0x4424`)], [
    Hardware preamble filter rejects standard private/CubeSat (`0x12`), Meshtastic/MeshCom (`0x2B`), and LoRaWAN (`0x34`) frames before MCU interrupt.
  ],
  [Spreading Factor], [`SF9` (Default)], [
    Balances dense forest/foliage link budget (`-132 dBm` sensitivity) against short airtime (`144.4 ms` per punch).
  ],
  [Channel Bandwidth], [`125 kHz`], [
    Standard narrowband LoRa channel (`434.7875–434.9125 MHz`), keeping occupied spectrum entirely above the `434.790 MHz` ISM boundary.
  ],
  [Coding Rate], [`4/5` (`CR = 1`) \ _(Optional: `4/7`)_], [
    Low overhead forward error correction (`4/5` default); relies on FoxMesh QoS 2 ACKs for retransmission. Optionally configurable to `4/7` (`CR = 3`) in high-interference urban environments.
  ],
  [Preamble & CRC], [`8 Symbols` / `CRC ON`], [
    Explicit header mode with hardware 16-bit payload CRC enabled.
  ],
  [TX Output Power], [`+14 dBm` to `+20 dBm` \ (`25 mW` – `100 mW`)], [
    Configurable per node; Austrian amateur primary allocation permits higher ERP than ISM `10 mW` limits while preserving battery life.
  ]
)

#callout("Austrian Amateur Radio Compliance (AFV / ÖVSV)", accent: brand-orange)[
  Operating on *434.850 MHz* outside the 433 MHz ISM segment requires an active amateur radio license (e.g., `OE3TKT`):
  1. *No Encryption:* All frames (Beacons and Checkpoints) must remain unencrypted plain binary/ASCII.
  2. *Call Sign ID:* Every Fox and Checkpoint node must transmit the organizer's call sign periodically via the Beacon frame (Section 2).
]

#block(breakable: false, width: 100%)[
  #text(font: sans-font, size: 9pt, weight: "bold", fill: brand-dark)[
    SDR Waterfall Spectrogram — FoxMesh LoRa PHY Frame (`434.850 MHz`, `125 kHz BW`, `SF9`)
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

        // 2. PREAMBLE: 8 Up-Chirps (y: 0.25 .. 1.85)
        let dy-sym = 0.20
        let st-pre = stroke(paint: chirp-pre, thickness: 1.15pt, cap: "round")
        for i in range(0, 8) {
          let y = 0.25 + i * dy-sym
          line((0.05, y), (w - 0.05, y + dy-sym), stroke: st-pre)
        }

        // 3. SYNC WORD 0x42: 2 versetzte Up-Chirps (y: 1.95 .. 2.45)
        draw-wrapped-chirp(1.95, 0.25, 0.25, chirp-sync)
        draw-wrapped-chirp(2.20, 0.25, 0.125, chirp-sync)

        // 4. SFD: 2.25 Down-Chirps (y: 2.55 .. 3.15)
        let st-sfd = stroke(paint: chirp-sfd, thickness: 1.15pt, cap: "round")
        line((w - 0.05, 2.55), (0.05, 2.80), stroke: st-sfd)
        line((w - 0.05, 2.80), (0.05, 3.05), stroke: st-sfd)
        line((w - 0.05, 3.05), (w * 0.75, 3.12), stroke: st-sfd)

        // 5. PHY HEADER & PAYLOAD: SF9 Data Chirps (y: 3.25 .. 6.95)
        let offsets = (0.18, 0.72, 0.41, 0.85, 0.10, 0.56, 0.33, 0.91, 0.64, 0.22, 0.79, 0.48, 0.14, 0.68, 0.37, 0.82, 0.51, 0.29)
        for (idx, f0) in offsets.enumerate() {
          let y = 3.25 + idx * dy-sym
          draw-wrapped-chirp(y, dy-sym, f0, chirp-data)
        }

        // 6. Frequenz-Achse (unten)
        content((0, -0.15), anchor: "north-west", padding: 2pt, text(font: sans-font, size: 6.5pt, fill: brand-dark)[`434.7875 MHz` \ (-62.5 kHz)])
        content((w / 2, -0.15), anchor: "north", padding: 2pt, text(font: sans-font, size: 6.8pt, weight: "bold", fill: chirp-sync)[`434.8500 MHz` \ (Center)])
        content((w, -0.15), anchor: "north-east", padding: 2pt, text(font: sans-font, size: 6.5pt, fill: brand-dark)[`434.9125 MHz` \ (+62.5 kHz)])

        // 7. Zeit-Pfeil (links)
        line((-0.35, 0.2), (-0.35, h - 0.2), mark: (end: ">", fill: brand-dark), stroke: 0.7pt + brand-dark)
        content((-0.55, h / 2), angle: 90deg, text(font: sans-font, size: 7pt, weight: "bold", fill: brand-dark)[Time ($t$)])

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

        draw-bracket(0.25, 1.85, 0.95, c-teal, "1. Preamble", "8 Up-Chirps (32.8 ms)")
        draw-bracket(1.95, 2.45, 2.05, chirp-sync, "2. Sync Word 0x42", "2 Offset Chirps (8.2 ms)")
        draw-bracket(2.55, 3.12, 3.05, rgb("#b45309"), "3. SFD Delimiter", "2.25 Down-Chirps (9.2 ms)")
        draw-bracket(3.25, 6.85, 5.05, c-teal, "4. Header & Payload", "23 SF9 Data Chirps (94.2 ms)")
      })
    ]
  ]
]


=== Sync Word Isolation Comparison

#table(
  columns: (1.7fr, 1.3fr, 1.5fr, 4.5fr),
  align: (left, center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else if y == 1 { brand-orange.lighten(88%) } else { none },

  table.header(
    ..header-cells("Network / Standard", "SX127x", "SX126x", "Isolation & Coexistence Behavior")
  ),

  [*FoxMesh (Binding)*], [`0x42`], [`0x4424`], [Dedicated ARDF competition mesh on `434.850 MHz`.],
  [Private / CubeSats], [`0x12`], [`0x1424`], [Standard Semtech private sync word used by TinyGS / amateur CubeSats.],
  [Meshtastic / MeshCom], [`0x2B`], [`0x24B4`], [Civilian & amateur off-grid meshes (`433.175 MHz`); isolated in hardware.],
  [LoRaWAN Public], [`0x34`], [`0x3444`], [Commercial LPWAN networks (TTN / Helium); rejected at PHY layer.]
)

=== Time-on-Air (ToA) Budget by Frame Type

Calculated using the Semtech SX126x/SX127x symbol timing model (`BW = 125 kHz`, `CR = 4/5`, `8-symbol preamble`, `Explicit Header`, `CRC ON`):

#table(
  columns: (2.2fr, 1.3fr, 1.3fr, 1.3fr, 2.9fr),
  align: (left, center, center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else if y == 2 { brand-orange.lighten(88%) } else { none },

  table.header(
    ..header-cells("Modulation Profile", "Checkpoint (11 B)", "Beacon 0 Nb (16 B)", "Beacon 4 Nb (36 B)", "Operational Use Case")
  ),

  [`SF8` / `125 kHz` / `4:5`], [`82.4 ms`], [`92.7 ms`], [`143.9 ms`], [High-density sprint events (> 300 runners)],
  [*`SF9` / `125 kHz` / `4:5`*], [*`144.4 ms`*], [*`164.9 ms`*], [*`267.3 ms`*], [*Default profile* — wooded/hilly terrain],
  [`SF10` / `125 kHz` / `4:5`], [`288.8 ms`], [`329.7 ms`], [`493.6 ms`], [Deep valley / alpine long-distance relay],
)

- *LoRa Symbol Timing ($T_"sym"$):* One LoRa chirp symbol encodes $"SF"$ raw bits ($9" bits"$ at default `SF9`, or $7.2" net payload bits"$ after `CR 4/5` forward error correction) over a symbol duration of $T_"sym" = 2^"SF" / "BW" = 4.096" ms"$ (`SF9` / `125 kHz`).
- *Checkpoint Symbol Budget:* An 11-byte Checkpoint frame requires $12.25$ preamble/sync symbols ($50.2" ms"$) plus $23$ encoded header/payload/CRC symbols ($94.2" ms"$), totaling $35.25" symbols"$ ($144.4" ms"$).

//============================================================================
// SECTION 2: FRAME HEADER & BEACON SPECIFICATION
//============================================================================
= Common Frame Header & Beacon Specification

Rather than relying on legacy APRS ASCII Data Type Identifiers (DTIs), every FoxMesh frame starts with a unified *1-byte binary `Frame Control` header (`Byte 0`)*. This provides native protocol versioning, explicit packet type dispatch, and priority flags while preserving 4-byte word alignment for subsequent 32-bit fields.

== Common Frame Control Header (`Byte 0`)

#table(
  columns: (1.4fr, 2.0fr, 5.2fr),
  align: (center, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Bit Range", "Field", "Encoding & Definition")
  ),
  [Bits 7–6], [Protocol Version], [`00` (`0`) = FoxMesh v1.x protocol family (bits `01`–`11` reserved for future major versions).],
  [Bits 5–3], [Packet Type], [
    `000` (`0`) = *Beacon / Telemetry Frame* (`0x00`) \
    `001` (`1`) = *Checkpoint Punch Frame* (`0x08`) \
    `010` (`2`) = *Checkpoint ACK Frame* (`0x10`) \
    `011` (`3`) = *Remote Control / Admin Command* (`0x18`) \
    `100`–`111` = Reserved for future extensions
  ],
  [Bits 2–0], [Frame Flags / QoS], [
    `Bit 2`: Urgent / Emergency flag (`1` = high priority) \
    `Bits 1–0`: QoS Level (`00` = Unacknowledged, `01` = Single-hop ACK, `10` = Multi-hop QoS 2)
  ]
)

== Beacon Frame Layout (Bytes 0–15)

The Beacon frame combines the binary `Frame Control` header with human-readable amateur radio call sign identification (`OE3TKT-03`) for straightforward spectrum monitoring and regulatory compliance.

#table(
  columns: (1.4fr, 2.2fr, 5fr),
  align: (center, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Offset", "Field / Type", "Specification & Description")
  ),

  [Byte 0], [Frame Control \ `uint8_t`], [
    *Common Header:* Set to `0x00` for standard v1.0 Beacon frames (`Version = 0`, `Type = 000`, `Flags = 000`).
  ],

  [Bytes 1–6], [`"OE3TKT"` \ `char[6]` (ASCII)], [
    *International Call Sign:* Formatted as a 1–2 character prefix, one or more digits, and a 1–3 letter suffix. Strictly 6 bytes wide; shorter call signs are right-padded with ASCII spaces (`0x20`).
  ],

  [Byte 7], [`"-"` (`0x2D`) or `"~"` (`0x7E`) \ `char`], [
    *Node Type Separator:* Hyphen (`-`) denotes an active primary node; tilde (`~`) denotes a backup or hot-standby node. Acts as a visual delimiter in raw hex/ASCII dumps.
  ],

  [Bytes 8–9], [`"03"` or `"S6"` \ `char[2]` (ASCII)], [
    *Station SSID Identifier:* Two-character ASCII sub-string identifying the node. Supports numeric IDs (`00`–`99`) or alphanumeric notation (e.g., `"S6"` for special station 6).
  ],

  [Byte 10], [Battery Level \ `uint8_t`], [
    *Own Battery Capacity:* Unsigned integer representing state of charge from `0` to `100` (%). Values `> 100` indicate external mains power or active charging.
  ],

  [Byte 11], [Network Flags \ `uint8_t`], [
    *Protocol & Routing Flags:* Reserved for mesh hop control and network status bits. Ensures Bytes 0–11 total exactly 12 bytes, aligning the following timestamp to a 4-byte word boundary.
  ],

  [Bytes 12–15], [Timestamp (`nnnn`) \ `int32_t` (LE)], [
    *Competition Timestamp:* Signed 32-bit Little-Endian integer storing milliseconds elapsed since `00:00:00 UTC` of the competition day. All official ARDF logs operate strictly in *UTC* (e.g., $"UTC" = "CET" - 1"h"$, $"UTC" = "CEST" - 2"h"$).
  ],

  [Bytes 16+], [Neighbor Table \ `xRSq...` (5 B/entry)], [
    *Heard Neighbor Nodes:* Variable-length array of 5-byte blocks reporting directly heard mesh neighbors.
  ]
)

== Heard Neighbor Nodes Block (Bytes 16+)

Each heard neighbor appends a fixed *5-byte block* (`xRSq`, where `x` is 2 bytes) starting at Byte 16:

#table(
  columns: (1.4fr, 2.2fr, 5fr),
  align: (center, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Relative Offset", "Field / Type", "Specification & Description")
  ),

  [+0 to +1 \ (Bytes 16–17)], [Neighbor SSID \ `char[2]` (ASCII)], [
    Two-character ASCII station ID matching Bytes 8–9 of the heard neighbor (e.g., `"03"` or `"S6"`).
  ],

  [+2 \ (Byte 18)], [RSSI (`R`) \ `uint8_t`], [
    Received Signal Strength Indicator offset by $+164$:
    $"RSSI"_"dBm" = "Byte"_18 - 164$ \
    _Example:_ `0x3A` ($58$) $-> 58 - 164 = -106 " dBm"$.
  ],

  [+3 \ (Byte 19)], [SNR (`S`) \ `int8_t`], [
    Signal-to-Noise Ratio scaled by a factor of $4$:
    $"SNR"_"dB" = "Byte"_19 / 4.0$ \
    _Example:_ `0x42` ($66$) $-> 66 / 4 = +16.5 " dB"$.
  ],

  [+4 \ (Byte 20)], [Status Byte (`q`) \ `uint8_t`], [
    Bit-packed neighbor battery state and 30-minute link stability counter (defined below).
  ]
)

=== Status Byte (`q`, Byte +4) Bit-Mapping

#table(
  columns: (1.4fr, 1.5fr, 5.7fr),
  align: (center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Bit Range", "Value / Range", "Definition")
  ),
  [Bits 7–6], [`00`], [*Normal:* Neighbor battery voltage nominal or externally powered.],
  [Bits 7–6], [`01`], [*Low:* Battery low; field maintenance recommended.],
  [Bits 7–6], [`10`], [*Critical:* Imminent shutdown risk.],
  [Bits 7–6], [`11`], [*Reserved:* Reserved for future telemetry flags.],
  [Bits 5–0], [`0` – `63`], [*Link Stability Counter:* Moving counter of beacons heard from this neighbor in the past 30 minutes. Links with count $>= 3$ are marked stable; entries drop to `0` and expire after 30 minutes of silence.]
)

// ============================================================================
// SECTION 3: CHECKPOINT MESSAGES
// ============================================================================
= Checkpoint Messages (Posten)

When an athlete punches a control point via RFID/NFC, the checkpoint node records the runner's ID and capture timestamp. During its next TDMA/CSMA transmit slot, the node dispatches a compact 11-byte Checkpoint Message with *QoS 2* semantics (guaranteed delivery, duplicate suppression, and deterministic acknowledgment).

== Byte-Level Frame Layout (Bytes 0–10)

#table(
  columns: (1.4fr, 2.2fr, 5fr),
  align: (center, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Offset", "Field / Type", "Specification & Description")
  ),

  [Byte 0], [Frame Control \ `uint8_t`], [
    *Common Header:* Set to `0x0A` for QoS 2 Checkpoint Punch (`Type = 001`, `QoS = 10`) or `0x10` for Checkpoint ACK (`Type = 010`).
  ],

  [Bytes 1–2], [Source SSID (`pp`) \ `char[2]` (ASCII)], [
    Two-character ASCII identifier of the reporting checkpoint node.
  ],

  [Byte 3], [Routing & Target (`M`) \ `uint8_t`], [
    Bit-packed hop counter (`Bits 7–5`) and destination SSID (`Bits 4–0`, supporting up to 32 target nodes). Places the subsequent timestamp cleanly at Byte 4.
  ],

  [Bytes 4–7], [Timestamp (`zzzz`) \ `int32_t` (LE)], [
    *Punch Timestamp:* Signed 32-bit Little-Endian milliseconds since `00:00:00 UTC`. Aligned to a 4-byte memory boundary for zero-copy ESP32 access.
  ],

  [Bytes 8–9], [Runner ID (`LL`) \ `uint16_t` (LE)], [
    *Participant Number:* Unsigned 16-bit integer identifying the athlete (`0` to `65535`). Mapped from the raw RFID UID internally.
  ],

  [Byte 10], [Extended Hops (`H`) \ `uint8_t`], [
    *Mesh Hop & Trace Field:* Tracks cumulative relay hops and auxiliary routing flags.
  ]
)

== Routing & Target Byte (`M`, Byte 3) Bit-Mapping

Because acknowledgments are explicitly distinguished via the `Frame Control` Packet Type (`010` in Byte 0), Byte 3 dedicates 5 bits to the destination address (`0`–`31`):

#table(
  columns: (1.4fr, 1.8fr, 5.4fr),
  align: (center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Bit Range", "Field", "Definition")
  ),
  [Bits 7–5], [Hop Count (`0`–`7`)], [Initialized to `0` when the destination is directly reachable. Incremented on relay or if no ACK arrives within 5 minutes. Packets exceeding max hops are dropped.],
  [Bits 4–0], [Target SSID (`0`–`31`)], [5-bit address of the destination node (typically Finish `00`, Start `01`, or spectator display gateways).]
)

== Acknowledgments, Retries & Deduplication

- *Acknowledgment Frame:* Upon receiving a valid checkpoint message, the destination node returns an identical 11-byte frame with the `Frame Control` Packet Type set to *`Checkpoint ACK` (`010`, Byte 0 = `0x10`)*.
- *Reverse Path Routing:* ACKs traverse the exact reverse path recorded during forward propagation.
- *Retry Policy:* Unacknowledged frames are retransmitted up to a configurable limit (default: *4 retries*).
- *Duplicate Filtering:* Relay and destination nodes deduplicate packets using the composite key `(Source SSID, Runner ID, Timestamp)`.

// ============================================================================
// SECTION 4: TDMA TIME-SLOT SCHEDULING & ARDF CYCLE SYNC
// ============================================================================
= TDMA Time-Slot Scheduling & Cycle Synchronization

To prevent RF desensitization, supply voltage sag, and packet collisions during active 80m or 2m direction-finding transmissions, FoxMesh synchronizes its LoRa medium access directly to the *standard IARU 5-minute ARDF fox cycle* ($300 "s"$ superframe).

== Alignment with the 5-Minute ARDF Cycle

In a standard IARU classic competition, five foxes (`Fox 1` through `Fox 5`) transmit sequentially for $60 "seconds"$ each within a repeating $5"-minute"$ ($300 "s"$) cycle. Each FoxMesh node derives its current cycle offset from its UTC-synchronized `timestamp_ms` clock:

$ t_"cycle" = floor("timestamp_ms" / 1000) mod 300 quad ["seconds"] $

- *TX Inhibit Rule (Fox Nodes):* A node assigned to Fox $k in {1..5}$ is strictly prohibited from transmitting LoRa frames during its active $60 "s"$ ARDF key-down window:
  $ 60(k - 1) <= t_"cycle" < 60k $
- *Beacon Window:* Each fox transmits its periodic *Beacon frame* during the first $5 "seconds"$ of the minute immediately _following_ its ARDF transmission window (when its PA is idle and battery voltage has stabilized, after $3 "s"$).

=== 5-Minute Superframe Schedule (Foxes 1–5 + Finish/Start)

#table(
  columns: (1.6fr, 2.2fr, 2.2fr, 3fr),
  align: (center, center, center, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Cycle Window", "Active ARDF Fox", "LoRa TX Inhibited", "Scheduled FoxMesh Activity")
  ),

  [`000–059 s` \ (Minute 1)], [*Fox 1* (`MOE`)], [Fox 1], [
    *Fox 5* broadcasts Beacon (`003–004 s`). \
    Checkpoints 2–5 & Finish exchange punches/ACKs.
  ],
  [`060–119 s` \ (Minute 2)], [*Fox 2* (`MOI`)], [Fox 2], [
    *Fox 1* broadcasts Beacon (`063–064 s`). \
    Checkpoints 1, 3–5 & Finish exchange punches/ACKs.
  ],
  [`120–179 s` \ (Minute 3)], [*Fox 3* (`MOS`)], [Fox 3], [
    *Fox 2* broadcasts Beacon (`123–124 s`). \
    Checkpoints 1–2, 4–5 & Finish exchange punches/ACKs.
  ],
  [`180–239 s` \ (Minute 4)], [*Fox 4* (`MOH`)], [Fox 4], [
    *Fox 3* broadcasts Beacon (`183–184 s`). \
    Checkpoints 1–3, 5 & Finish exchange punches/ACKs.
  ],
  [`240–299 s` \ (Minute 5)], [*Fox 5* (`MO5`)], [Fox 5], [
    *Fox 4* broadcasts Beacon (`243–244 s`). \
    Checkpoints 1–4 & Finish exchange punches/ACKs.
  ]
)

== Intra-Second Sub-Slotting & Collision Avoidance

Outside of a node's 60-second ARDF inhibit window, outbound *Checkpoint Messages* and *ACKs* are scheduled using deterministic *1-second TDMA frames* divided into *four $250 "ms"$ sub-slots*:

- *Sub-Slot Duration ($250 "ms"$):* Accommodates one `SF9 / 125 kHz` Checkpoint or ACK packet (`144.4 ms` Time-on-Air) plus $105.6 "ms"$ guard time for transceiver turnaround (`TX` $<->$ `RX`) and clock drift tolerance.

- *Deterministic Slot Assignment:* To prevent simultaneous transmissions when multiple runners punch different controls within the same second, each node calculates its allowed transmit sub-slot $S in {0, 1, 2, 3}$ from its numeric SSID and the current UTC second $t_"sec"$:

$ S = ("SSID"_"num" + t_"sec") mod 4 $

#callout("Sprint & Beacon Event Adaptation", accent: rgb("#1e6b52"))[
  For *ARDF Sprint* events (where foxes operate on a $12 "s"$ cycle inside a $60 "s"$ superframe), set the superframe modulus to `60` seconds and apply the identical TX inhibit rule:
  $ 12(k - 1) <= (t_"sec" mod 60) < 12k $
  Continuous *Beacon / Finish* transmitters without silent intervals use Channel Activity Detection (CAD) with randomized $250 "ms"$ slot backoff.
]

=== Visual TDMA Timing & QoS 2 State Machine

#block(breakable: false, width: 100%)[
  #text(font: sans-font, size: 9pt, weight: "bold", fill: brand-dark)[A) 5-Minute ARDF Superframe & 1-Second Sub-Slot Zoom]
  #v(4pt)
  #rect(width: 100%, stroke: 0.5pt + border-gray, fill: brand-gray.lighten(40%), radius: 4pt, inset: 10pt)[
    #set text(font: sans-font, size: 7.5pt)
    *300 s IARU Classic Cycle (Fox 1 – Fox 5):*
    #v(3pt)
    #grid(
      columns: (1fr, 1fr, 1fr, 1fr, 1fr),
      gutter: 3pt,
      ..range(1, 6).map(i => {
        let start = (i - 1) * 60
        let end = i * 60 - 1
        rect(width: 100%, fill: white, stroke: 0.6pt + border-gray, radius: 3pt, inset: 5pt)[
          *Fox #i* (#start–#end)#h(0.14em)s\
          #text(fill: brand-orange, weight: "bold")[TX Inhibit (60#h(0.14em)s)] \
          #text(fill: rgb("#1e6b52"))[Next min +3..4#h(0.14em)s: Beacon]
        ]
      })
    )
    #v(8pt)
    *1-Second TDMA Frame (4 × 250#h(0.14em)ms Deterministic Sub-Slots):*
    #v(3pt)
    #grid(
      columns: (1fr, 1fr, 1fr, 1fr),
      gutter: 4pt,
      ..range(0, 4).map(s => {
        let t0 = s * 250
        let t1 = (s + 1) * 250
        rect(width: 100%, fill: white, stroke: 0.6pt + brand-dark, radius: 3pt, inset: 5pt)[
          *Sub-Slot #s* (#t0–#t1)#h(0.14em)ms\
          #box(width: 58%, height: 7pt, fill: brand-orange, radius: 1pt)
          #box(width: 38%, height: 7pt, fill: border-gray, radius: 1pt) \
          #text(size: 6.8pt)[`144.4 ms` ToA | `105.6 ms` Guard]
        ]
      })
    )
  ]
]

#v(8pt)

#block(breakable: false, width: 100%)[
  #text(font: sans-font, size: 9pt, weight: "bold", fill: brand-dark)[B) Checkpoint QoS 2 Transmission State Machine]
  #v(4pt)
  #rect(width: 100%, stroke: 0.5pt + border-gray, fill: brand-gray.lighten(40%), radius: 4pt, inset: 10pt)[
    #set text(font: sans-font, size: 7.5pt, weight: "bold")
    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
      gutter: 4pt,
      align: center + horizon,
      rect(width: 100%, fill: white, stroke: 0.8pt + brand-dark, radius: 3pt, inset: 6pt)[
        RFID PUNCH \ #text(weight: "regular", size: 6.8pt)[Queue Packet]
      ],
      [→],
      rect(width: 100%, fill: white, stroke: 0.8pt + brand-orange, radius: 3pt, inset: 6pt)[
        WAIT_SLOT \ #text(weight: "regular", size: 6.8pt)[Check Inhibit & Slot $S$]
      ],
      [→],
      rect(width: 100%, fill: brand-orange.lighten(85%), stroke: 0.8pt + brand-orange, radius: 3pt, inset: 6pt)[
        TX & WAIT_ACK \ #text(weight: "regular", size: 6.8pt)[Retry ≤ 4× on Timeout]
      ],
      [→],
      rect(width: 100%, fill: rgb("#1e6b52").lighten(85%), stroke: 0.8pt + rgb("#1e6b52"), radius: 3pt, inset: 6pt)[
        DELIVERED \ #text(weight: "regular", size: 6.8pt)[ACK (`0x10`) Verified]
      ]
    )
  ]
]

// ============================================================================
// SECTION 5: HARDWARE OPTIMIZATION & C++ REFERENCE
// ============================================================================
= ESP32 & LoRa Hardware Optimization

== Memory Alignment & RF Airtime Architecture

On 32-bit Little-Endian microcontrollers (*ESP32 Xtensa LX6/LX7* and *ESP32-C3/C6 RISC-V*), reading a 32-bit integer (`int32_t`) from a memory address not divisible by 4 triggers multi-cycle unaligned load penalties or `LoadStoreAlignmentCause` exceptions.

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  callout("Zero-Copy Pointer Casting", accent: rgb("#1e6b52"))[
    Placing `timestamp_ms` at *Byte 12* (Beacon) and *Byte 4* (Checkpoint) aligns both 32-bit timestamps to exact 4-byte word boundaries, allowing direct struct casting from the LoRa RX buffer without `memcpy()`.
  ],
  callout("Zero Padding Overhead", accent: brand-orange)[
    Alignment is achieved purely by field ordering rather than inserting dummy `0x00` padding bytes—minimizing LoRa Time-on-Air (ToA), battery drain, and channel collision probability.
  ]
)

=== 32-Bit Word Alignment Map

#table(
  columns: (1.5fr, 1fr, 1fr, 1fr, 1fr),
  align: center,
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else if (y == 4 or y == 6) and x > 0 { brand-orange.lighten(85%) } else { none },

  table.header(
    ..header-cells("Word Offset", "Byte +0", "Byte +1", "Byte +2", "Byte +3")
  ),
  [*Beacon `0x00`*], [`FrameCtrl`], [`Callsign`], [`Callsign`], [`Callsign`],
  [*Beacon `0x04`*], [`Callsign`], [`Callsign`], [`Callsign`], [`'-'` / `'~'`],
  [*Beacon `0x08`*], [`SSID`], [`SSID`], [`Battery`], [`NetFlags`],
  [*Beacon `0x0C`*], table.cell(colspan: 4)[*`int32_t timestamp_ms` (Bytes 12–15, 32-Bit Aligned)*],
  [*Checkpt `0x00`*], [`FrameCtrl`], [`SSID`], [`SSID`], [`Target (M)`],
  [*Checkpt `0x04`*], table.cell(colspan: 4)[*`int32_t timestamp_ms` (Bytes 4–7, 32-Bit Aligned)*],
  [*Checkpt `0x08`*], table.cell(colspan: 2)[`uint16_t runner_id` (Bytes 8–9)], [`HopCount`], [_End of Frame_],
)

== Complete Reference C++ Implementation (ESP-IDF / Arduino)

```cpp
#include <Arduino.h>
#include <RadioLib.h>
#include <stdint.h>

// ============================================================================
// 1. FoxMesh RF & TDMA Constants (Austria 70cm Amateur Radio Band)
// ============================================================================
constexpr float    FOXMESH_FREQ_MHZ     = 434.850f;
constexpr float    FOXMESH_BW_KHZ       = 125.0f;
constexpr uint8_t  FOXMESH_SF           = 9;
constexpr uint8_t  FOXMESH_CR           = 5;     // Coding Rate 4/5 (optional: 7 for 4/7)
constexpr uint8_t  FOXMESH_SYNC_WORD    = 0x42;  // SX126x hardware reg: 0x4424
constexpr int8_t   FOXMESH_TX_POWER     = 17;    // +17 dBm (~50 mW)
constexpr uint16_t FOXMESH_PREAMBLE     = 8;
constexpr uint8_t  FOXMESH_PROTO_VER    = 0;     // 0 = v1.x protocol family

constexpr uint32_t ARDF_CLASSIC_CYCLE_S = 300;   // 5 minutes (5 foxes x 60s)
constexpr uint32_t ARDF_FOX_WINDOW_S    = 60;    // 1 minute per fox
constexpr uint32_t TDMA_SUBSLOTS        = 4;     // 4 x 250 ms slots per second

// ============================================================================
// 2. Frame Control Header & Zero-Copy Memory-Aligned Packet Structures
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
    char ssid[2];           // +0..1: Neighbor SSID (e.g., "03")
    uint8_t rssi_offset;    // +2:    RSSI + 164
    int8_t snr_x4;          // +3:    SNR * 4
    uint8_t status_q;       // +4:    Bits 7-6: Battery | Bits 5-0: 30m Hear Count
};

struct BeaconPacket {
    uint8_t frame_ctrl;             // Offset 0:  Ver[7:6] | Type[5:3]=0 | Flags[2:0]
    char callsign[6];               // Offset 1:  Space-padded callsign (e.g., "OE3TKT")
    char separator;                 // Offset 7:  '-' (primary) or '~' (standby)
    char ssid[2];                   // Offset 8:  Station SSID (e.g., "03")
    uint8_t battery;                // Offset 10: 0-100% (>100 = charging/mains)
    uint8_t net_flags;              // Offset 11: Protocol & routing control flags
    int32_t timestamp_ms;           // Offset 12: 4-BYTE ALIGNED UTC ms since 00:00
    NeighborEntry neighbors[];      // Offset 16+: Variable neighbor blocks (5 B each)
};

struct CheckpointPacket {
    uint8_t frame_ctrl;     // Offset 0:  Ver[7:6] | Type[5:3]=1 or 2 | Flags[2:0]
    char ssid[2];           // Offset 1:  Reporting checkpoint SSID (e.g., "04")
    uint8_t routing_target; // Offset 3:  Bits 7-5: Hops | Bits 4-0: Target SSID (0..31)
    int32_t timestamp_ms;   // Offset 4:  4-BYTE ALIGNED UTC ms since 00:00
    uint16_t runner_id;     // Offset 8:  Athlete ID (0..65535)
    uint8_t hop_count;      // Offset 10: Extended hop count / routing trace
};

#pragma pack(pop)

static_assert(offsetof(BeaconPacket, timestamp_ms) % 4 == 0, "Beacon timestamp unaligned!");
static_assert(offsetof(CheckpointPacket, timestamp_ms) % 4 == 0, "Checkpoint timestamp unaligned!");

// ============================================================================
// 3. Radio Initialization & TDMA Slot Scheduler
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
        Serial.printf("[ERR] SX1262 init failed (code %d)\n", state);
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

    // 1. Enforce strict TX Inhibit while co-located 80m/2m Fox is keyed up
    if (fox_index >= 1 && fox_index <= 5) {
        uint32_t inhibit_start = (fox_index - 1) * ARDF_FOX_WINDOW_S;
        uint32_t inhibit_end   = inhibit_start + ARDF_FOX_WINDOW_S;
        if (cycle_sec >= inhibit_start && cycle_sec < inhibit_end) {
            return {false, false};
        }
    }

    // 2. Determine active 250 ms sub-slot (0..3)
    uint8_t active_subslot = ms_in_sec / 250;
    uint8_t my_subslot     = (numeric_ssid + total_sec) % TDMA_SUBSLOTS;
    bool in_slot_window    = (active_subslot == my_subslot) && ((ms_in_sec % 250) < 30);

    // 3. Dedicated Beacon window: first 5s immediately after this fox's TX minute
    bool beacon_window = false;
    if (fox_index >= 1 && fox_index <= 5) {
        uint32_t beacon_start = ((fox_index * ARDF_FOX_WINDOW_S) + 3) % ARDF_CLASSIC_CYCLE_S;
        beacon_window = (cycle_sec >= beacon_start) && (cycle_sec < beacon_start + 2);
    }

    return {in_slot_window, in_slot_window && beacon_window};
}

// ============================================================================
// 4. Zero-Copy Incoming Packet Parser
// ============================================================================
void processIncomingLoRa(const uint8_t *rxBuffer, size_t packetLength) {
    if (packetLength < 1) return;

    uint8_t frameCtrl = rxBuffer[0];
    if (getProtoVersion(frameCtrl) != FOXMESH_PROTO_VER) {
        Serial.printf("[WARN] Unsupported protocol version: %u\n", getProtoVersion(frameCtrl));
        return;
    }

    switch (getPacketType(frameCtrl)) {
        case FoxPacketType::CHECKPOINT:
        case FoxPacketType::ACK: {
            if (packetLength < sizeof(CheckpointPacket)) return;
            const auto *cp = reinterpret_cast<const CheckpointPacket *>(rxBuffer);

            bool isAck     = (getPacketType(cp->frame_ctrl) == FoxPacketType::ACK);
            uint8_t target = cp->routing_target & 0x1F;

            Serial.printf("[CP] Runner %u | Time: %ld ms | Target: %u | ACK: %d\n",
                          cp->runner_id, (long)cp->timestamp_ms, target, isAck);
            break;
        }
        case FoxPacketType::BEACON: {
            if (packetLength < sizeof(BeaconPacket)) return;
            const auto *beacon = reinterpret_cast<const BeaconPacket *>(rxBuffer);

            Serial.printf("[BCN] %.6s%c%.2s | Bat: %u%% | Time: %ld ms\n",
                          beacon->callsign, beacon->separator, beacon->ssid,
                          beacon->battery, (long)beacon->timestamp_ms);
            break;
        }
        default:
            Serial.printf("[WARN] Unknown FrameCtrl: 0x%02X\n", frameCtrl);
            break;
    }
}
```

// ============================================================================
// APPENDIX: LIST OF ABBREVIATIONS
// ============================================================================
#pagebreak()
#set heading(numbering: none)
#show table: set block(breakable: true)

= Appendix A: List of Abbreviations

#table(
  columns: (1.5fr, 3fr, 4.5fr),
  align: (left, left, left),
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { brand-gray } else { none },

  table.header(
    ..header-cells("Acronym", "Full Term", "Description & FoxMesh Context")
  ),

  [*ACK*], [Acknowledgment], [Confirmation frame (`0x10`) sent by destination node upon receiving a checkpoint punch.],
  [*AFV*], [Amateurfunkverordnung], [Austrian Amateur Radio Ordinance; federal regulation governing call sign ID and unencrypted transmission rules.],
  [*APRS*], [Automatic Packet Reporting System], [Amateur radio digital communications protocol (e.g., LoRa-APRS on `433.775 MHz`).],
  [*ARDF*], [Amateur Radio Direction Finding], [Competitive radio orienteering sport ("Foxhunting").],
  [*ASCII*], [American Standard Code for Information Interchange], [Character encoding used for call signs and station SSIDs.],
  [*BW*], [Bandwidth], [LoRa channel width (default: `125 kHz`).],
  [*CAD*], [Channel Activity Detection], [LoRa transceiver feature used for listen-before-talk collision avoidance.],
  [*CET / CEST*], [Central European (Summer) Time], [Local time zones (`UTC+1 h` / `UTC+2 h`).],
  [*CR*], [Coding Rate], [Forward error correction ratio in LoRa modulation (default: `4/5`, optional: `4/7`).],
  [*CRC*], [Cyclic Redundancy Check], [Hardware 16-bit payload checksum to detect transmission errors.],
  [*CSMA*], [Carrier Sense Multiple Access], [Media access control protocol sensing channel activity before transmission.],
  [*CSS*], [Chirp Spread Spectrum], [LoRa physical-layer modulation technique encoding bits via wideband frequency chirps.],
  [*DTI*], [Data Type Identifier], [Legacy APRS ASCII packet type prefix replaced by FoxMesh's 1-byte `Frame Control`.],
  [*ERP*], [Effective Radiated Power], [Total directional radio frequency power radiated by an antenna.],
  [*ESP-IDF*], [Espressif IoT Development Framework], [Official software development framework for ESP32 microcontrollers.],
  [*GPS*], [Global Positioning System], [Satellite navigation system used as an optional UTC clock discipline source.],
  [*IARU*], [International Amateur Radio Union], [Governing body defining Region 1 band plans and the 5-minute ARDF fox cycle.],
  [*IP*], [Internet Protocol], [Network-layer addressing protocol omitted in FoxMesh to avoid packet header overhead.],
  [*ISM / SRD*], [Industrial, Scientific & Medical / Short Range Devices], [License-exempt frequency segment (`433.050–434.790 MHz`) adjacent to FoxMesh.],
  [*LE*], [Little-Endian], [Byte-ordering format storing the least significant byte at the lowest memory address.],
  [*LoRa*], [Long Range], [Chirp spread spectrum radio modulation technique for low-power, long-range links.],
  [*LoRaWAN*], [Long Range Wide Area Network], [Standardized LPWAN protocol (isolated via Sync Word `0x34`).],
  [*LPWAN*], [Low-Power Wide-Area Network], [Wireless telecommunication wide area network (e.g., TTN, Helium).],
  [*MAC*], [Medium Access Control], [Layer 2 sub-layer governing TDMA sub-slotting and 5-minute ARDF TX-inhibit windows.],
  [*MCU*], [Microcontroller Unit], [Embedded processor executing node firmware (ESP32 Xtensa / RISC-V).],
  [*NFC / RFID*], [Near Field Communication / Radio-Frequency Identification], [Contactless athlete punching technology used at ARDF control points.],
  [*OSI*], [Open Systems Interconnection], [7-layer conceptual networking model used to structure FoxMesh's embedded protocol stack.],
  [*ÖVSV*], [Österreichischer Versuchssenderverband], [Austrian Amateur Radio Society; national IARU member organization.],
  [*PA*], [Power Amplifier], [RF output amplifier stage of the 80m/2m ARDF transmitter.],
  [*PHY*], [Physical Layer], [Layer 1 of the OSI model handling raw LoRa radio transmission and sync word filtering.],
  [*QoS*], [Quality of Service], [Delivery guarantee level (`QoS 2` ensures deterministic, deduplicated checkpoint delivery).],
  [*RF*], [Radio Frequency], [Electromagnetic wave frequencies used for wireless communication and direction finding.],
  [*RSSI*], [Received Signal Strength Indicator], [Measured power level of a received LoRa packet in `dBm`.],
  [*RX / TX*], [Receive / Transmit], [Radio transceiver reception and transmission states.],
  [*SF*], [Spreading Factor], [LoRa chirp spreading parameter balancing range and airtime (default: `SF9`).],
  [*SNR*], [Signal-to-Noise Ratio], [Ratio of desired signal power to background noise in `dB`.],
  [*SSID*], [Secondary Station Identifier], [Two-character node sub-address (e.g., `"03"` or `"S6"`).],
  [*TDMA*], [Time Division Multiple Access], [Deterministic time-slot scheduling (`4 × 250 ms` sub-slots per second).],
  [*ToA*], [Time-on-Air], [Total duration a LoRa packet occupies the radio channel (in `ms`).],
  [*TTN*], [The Things Network], [Global collaborative LoRaWAN network.],
  [*UDP*], [User Datagram Protocol], [Lightweight connectionless transport protocol; replaced by FoxMesh's native `QoS 2` framing.],
  [*UID*], [Unique Identifier], [Hardware serial number of an athlete's RFID/NFC tag.],
  [*UTC*], [Coordinated Universal Time], [Primary time standard used for all FoxMesh timestamps and competition logs.]
)
