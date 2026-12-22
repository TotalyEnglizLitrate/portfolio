// Resume content, independent of layout.
// `resume(layout)` takes a dictionary of layout functions (see layout-pdf.typ
// and layout-html.typ) and renders the content with them. Spacing arguments
// (`before:`, `top:`, `gap`) are hints that only the PDF layout uses.
#import "contact.typ": contacts, name

#let resume(layout) = {
  let (
    header,
    section,
    subheading,
    projheading,
    items,
    items-flush,
    sublist,
    note,
    gap,
    small,
    bar,
    LaTeX,
    approx,
  ) = layout
  [
    // ---------------- header ----------------
    #header(name, contacts)

    // ---------------- education ----------------
    #gap(0.5pt)
    #section(before: 9.5pt)[Education]
    #subheading[Shiv Nadar University][Chennai, IN][B.Tech CSE with Cybersecurity][Sept. 2024 -- May 2028]
    #note(top: 2.5pt)[*CGPA*: 8.15/10 across 4 Semesters]

    // ---------------- experience ----------------
    #section(before: 2.5pt)[Experience]
    #projheading(
      [*Sandbox Labs* #bar #emph[libvirt/KVM, Go, PostgreSQL, Redis, goose, MinIO, k8s]],
      [#link("https://sandboxlabs.in/")[Site] #bar Chennai, IN],
      [Cloud lab platform #bar Backend/Infrastructure Engineer (Intern)],
      [Feb. 2026 -- Aug. 2026],
    )
    #items(
      [*Built VM snapshots*: saving a lab used to mean copying whole disks, so each snapshot is a registry image (offline capture, multi-layer backing chains) that stores only its changes, typically KBs to a few MB, on top of its parent. Any saved point can restore or launch a lab. Example: a \~3 GB base stored once and shared across users saves an estimated 90% of storage at 10 users, 99% at 100],
      [*Shipped community lab templates*: instructors kept rebuilding identical labs, so templates (role-gated export, clone-to-personal-lab, cascade cleanup) let a lab be built once, shared, and cloned in one step],
      [*Fixed laggy noVNC consoles*: sessions lagged and dropped, fixed by adding WS keepalive and per-VM session caps; also fixed libvirt/domain-XML bugs, so fewer labs fail to start and consoles stay responsive],
      [*Closed a privilege-escalation gap, cut redundant work*: delegated roles could grant more than they held, so grants are now bounded to the caller's own rights; an idempotency check stops running labs being re-provisioned, and batched, cached lab-owner lookups speed up the billing metering tick],
      [*Deployed services on Kubernetes*: Helm and Flux GitOps make releases declarative and reproducible],
    )

    // ---------------- projects ----------------
    #section(before: 5.5pt)[Projects]
    #projheading(
      [*Edita CTF* #bar #emph[TypeScript, Next.js, Supabase, cmd-ts]],
      [#link("https://github.com/FrenzyVJN/EditaCTF_CLI")[GitHub] #bar #link(
          "https://editactf.snuc.cc",
        )[Site]],
      [Co-maintainer #bar #approx 1000 active users],
      [Oct. 2025 -- Present],
    )
    #items(
      [*Co-maintain a terminal-style CTF platform*: gives SNUC Coding Club competitions a home on Next.js and Supabase, with players solving challenges in a hacker-style in-browser shell],
      [*Rebuilt the in-browser CLI*: it was sluggish from excess server round-trips, so it moved to cmd-ts with tab-completion and tabulated output, plus lazy fetching and caching so data loads only when needed],
      [*Hardened flag submission*: scoring has to be trustworthy, so the API now validates inputs server-side and handles errors cleanly, and answers can't be forged or crash the endpoint],
    )
    #projheading(
      [*Foodie - A unified swiggy/zomato tui* #bar #emph[Python, FastAPI, MCP, Textual]],
      [#link("https://github.com/TotalyEnglizLitrate/foodie")[GitHub]],
      [Designer/Developer],
      [Oct. 2026 -- Present],
    )
    #items(
      [*Unified two ordering apps*: ordering normally means juggling two apps, so it uses Swiggy/Zomato's MCPs to offer full ordering from one terminal UI],
      [Compares prices across both providers so the cheaper option is visible at a glance, with no app-switching],
      [Full ordering flow in the terminal: cart, UPI QR or cash-on-delivery payment, and order tracking, with credentials kept in the system keyring],
      [Renders dish images inline via the Kitty graphics protocol on supported terminals],
    )
    #projheading(
      [*NullForm* #bar #emph[TypeScript, React, Supabase, Semaphore, zk-SNARKs]],
      [#link("https://github.com/TotalyEnglizLitrate/nullform")[GitHub] #bar #link("https://nullform.engliz.dev")[Site]],
      [Designer/Developer],
      [Nov. 2026 -- Present],
    )
    #items(
      [Anonymous forms for verified users: Groth16 zero-knowledge membership proofs confirm eligibility without revealing identity, and nullifiers block duplicate submissions so each member can respond exactly once],
      [*Anonymous by design, not by promise*: the server never learns who submitted what, only that they are eligible to submit and have not submitted before],
      [*Built in-browser proving and a public audit page*: proofs are generated in a Web Worker, so identity never leaves the device; anyone can re-verify receipts and the Sepolia anchor],
      [*Built a serverless backend*: Vercel functions and Supabase, with row-level security so users can only access their own data],
    )
    #projheading(
      [*Chennai Two* #bar #emph[Kotlin, Jetpack Compose, TypeScript, Ktor, MapLibre, Nix]],
      [#link("https://github.com/TotalyEnglizLitrate/chennai_two")[GitHub] #bar #link("https://chennai2.engliz.dev")[Site]],
      [Designer/Developer],
      [Dec. 2026 -- Present],
    )
    #items(
      [*Reverse-engineered a React Native transit app's private API*: intercepted its traffic with mitmproxy, decompiled the app (jadx, Hermes) and extracted endpoints from its JS bundle, then merged both into a recovered OpenAPI spec],
      [*Analysed third-party SDK hardening*: decompiled a ticketing SDK and its native library to map its integrity checks, XOR signing and AES token scheme; train booking needs an issued credential, so it is documented, not bypassed],
      [*Shipped web and Android clients with*: live bus tracking, route search, bus + metro booking, QR tickets, offline maps; encrypted sessions, `FLAG_SECURE` QR codes],
    )


    // ---------------- skills ----------------
    #section(before: 5.5pt)[Technical Skills]
    #note(top: 2pt)[
      *Languages*: *Python*, *Rust*, *nix*, *C++*, fish, bash, Go, Java, JavaScript/TypeScript, #LaTeX, Typst \
      *Databases*: PostgreSQL, Redis, SQLite, Supabase, Firebase/Firestore \
      *Frameworks & Libraries*: FastAPI, axum, tokio, Textual, rich, SQLAlchemy, sqlx, pgx, go-redis, React, Node.js, Next.js \
      *Tools & DevOps*: *Git*, *Docker*, *Kubernetes*, *Linux*, *Nix(OS)*, *uv*, *cargo*, *devbox*, GitHub/Codeberg, helm, fluxcd, argocd
    ]

    // ---------------- EAA ----------------
    #section(before: 5.5pt)[Extra Academic Activities]
    #subheading[Coding Club #bar Cybersecurity Vertical][SNU Chennai][Senior Core Member][Mar. 2025 -- Present]
    #items(
      [Organized events, CTFs and workshops; led weekly CTFs for multiple weeks and a POSIX binary reverse engineering workshop],
    )
    #subheading(
      top: 2pt,
    )[Teaching Club #bar Technical and Teaching vertical][SNU Chennai][Senior Core Member][Sept. 2025 -- Present]
    #items(
      [Co-ordinated internal technical requirements; ran revision sessions for Programming in C (theory & lab) and Data Structures],
    )

    // achievements & honours: now part of EAA above
    #gap(3pt)
    #items-flush(
      [*Open-source*: 21 merged PRs (features & fixes) across 7 open-source projects, including:
        #sublist(
          [#link("https://github.com/noctalia-dev/noctalia")[*Noctalia*] (C++23 Wayland desktop shell): 13 PRs. Features: launcher provider prefixes/toggles, clipboard delete actions, `smart` bar auto-hide IPC. Fixes: wifi toggle state race, VPN disconnect, Bluetooth row expansion, multi-monitor control-center layout],
          [#link("https://github.com/NixOS/nixpkgs/pull/513876")[*nixpkgs*]: bumped fishPlugins.bass],
          [#link("https://github.com/nix-community/stylix/pull/2431")[*stylix*]: fixed fish transparent-pane handling under zellij],
          [#link("https://github.com/abenz1267/elephant/pull/228")[*elephant*]: added a playerctl provider plugin],
        )],
      [*EditaCTF 2.0*: Placed 2nd in the flagship CTF event held by the SNUC Coding Club],
      [*Binary Clash 360 (IIT-M CyStar)*: Top 25 in prelims; bootcamp on Linux/Android binary reverse engineering, on-site CTF at IIIT-DM],
      [Completed #link("https://github.com/TotalyEnglizLitrate/Advent-of-Code")[*Advent of Code*] #link("https://github.com/TotalyEnglizLitrate/Advent-of-Code/tree/main/2025")[2025]],
      [*Volunteer Staff (Helper)*, Python Discord (#link("https://www.pythondiscord.com/")[Site] #bar #link("https://discord.gg/python")[discord.gg/python]): core staff role earned for help quality, answering Python questions],
      [#link("https://archive.nptel.ac.in/content/noc/NOC25/SEM1/Ecertificates/106/noc25-cs13/Course/NPTEL25CS13S124320441204260818.pdf")[*Compiler Design*] #bar NPTEL - IIT Kharagpur (Apr. 2025): lexing, parsing and code generation; applying it in #link("https://github.com/TotalyEnglizLitrate/rlox")[rlox] (WIP), a Rust implementation of the Lox language],
    )
  ]
}
