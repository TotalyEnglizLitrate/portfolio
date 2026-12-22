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
      [Online lab platform for running virtual computers #bar Backend/Infrastructure Engineer (Intern)],
      [Feb. 2026 -- Aug. 2026],
    )
    #items(
      [*Built reusable "snapshots"*: saving a lab used to mean copying everything, so snapshots (even stacked ones) now store only what changed, often just KBs, and a lab can start from any saved point. Example: a \~3 GB base stored once and shared saves an estimated 90% of storage at 10 users, 99% at 100],
      [*Built shareable lab templates*: instructors kept rebuilding identical labs, so anyone can now copy a template into their own lab in one step. A lab is built once and reused by the whole community, with nothing left behind when deleted],
      [*Fixed laggy remote screens*: sessions lagged and dropped, fixed by keeping connections alive and capping sessions per machine; also fixed setup bugs, so fewer labs fail to start],
      [*Closed a security gap, sped up billing*: users could grant more access than they had, so sharing is now capped at your own level; labs already running are no longer set up twice, and billing is faster thanks to reused lookups],
      [*Deployed services on Kubernetes*: a cloud hosting system, using automated CI/CD tools so releases are repeatable],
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
      [*Co-maintain a terminal-style contest platform*: gives SNUC Coding Club cybersecurity contests a home, as an online puzzle platform styled like a computer terminal],
      [*Rebuilt the in-browser command line*: it was sluggish from too many round-trips to the server, so it now has auto-complete and neat tables, and loads data only when needed, reducing wait times],
      [*Strengthened answer submission*: scoring has to be trustworthy, so server-side checks and better error handling now stop answers being forged],
    )
    #projheading(
      [*Foodie - A unified swiggy/zomato tui* #bar #emph[Python, FastAPI, MCP, Textual]],
      [#link("https://github.com/TotalyEnglizLitrate/foodie")[GitHub]],
      [Designer/Developer],
      [Oct. 2026 -- Present],
    )
    #items(
      [*Unified two ordering apps*: ordering normally means juggling two apps, so it connects to Swiggy's and Zomato's official integrations for complete food ordering in one place],
      [Lets users compare prices across the two services, so the cheaper option is visible at a glance, with no app-switching],
      [Full ordering flow in a text-based app: cart, UPI QR or cash-on-delivery payment, and order tracking, with login details stored securely on the device],
      [Shows dish images right inside the terminal where supported],
    )
    #projheading(
      [*NullForm* #bar #emph[TypeScript, React, Supabase, Semaphore, zk-SNARKs]],
      [#link("https://github.com/TotalyEnglizLitrate/nullform")[GitHub] #bar #link("https://nullform.engliz.dev")[Site]],
      [Designer/Developer],
      [Nov. 2026 -- Present],
    )
    #items(
      [Anonymous forms for verified users: cryptographic proofs confirm eligibility without revealing identity, and block duplicate submissions so each member can respond exactly once],
      [*Anonymous by design, not by promise*: the server never learns who submitted what, only that they are eligible to submit and have not submitted before],
      [*Built in-browser proving and a public audit page*: proofs are created in the user's own browser, so identity never leaves the device; anyone can check receipts against a public blockchain record (Sepolia)],
      [*Built a serverless backend*: Vercel and Supabase, with database-level rules so users can only access their own data],
    )
    #projheading(
      [*Chennai Two* #bar #emph[Kotlin, Jetpack Compose, TypeScript, Ktor, MapLibre, Nix]],
      [#link("https://github.com/TotalyEnglizLitrate/chennai_two")[GitHub] #bar #link("https://chennai2.engliz.dev")[Site]],
      [Designer/Developer],
      [Dec. 2026 -- Present],
    )
    #items(
      [*Reverse-engineered a transit app's private server interface*: recorded its network traffic and took the app apart to write a full specification of the server],
      [*Analysed a third-party component's defences*: mapped the ticketing component's anti-tampering checks; train booking needs an official credential, so it's not bypassed],
      [*Built web and Android apps with*: live bus tracking, route search, bus and metro booking, QR tickets, offline maps; encrypted logins, screenshot-proof QR codes],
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
      [Planned and ran events and workshops; led weekly cybersecurity competitions and a program-dissection workshop],
    )
    #subheading(
      top: 2pt,
    )[Teaching Club #bar Technical and Teaching vertical][SNU Chennai][Senior Core Member][Sept. 2025 -- Present]
    #items(
      [Coordinated the club's technical needs; ran revision sessions for Programming in C (theory & lab) and Data Structures],
    )

    // achievements & honours: now part of EAA above
    #gap(3pt)
    #items-flush(
      [*Open-source*: 21 accepted contributions across 7 open-source projects, including:
        #sublist(
          [#link("https://github.com/noctalia-dev/noctalia")[*Noctalia*] (Linux desktop, C++23): 13 changes. Features: app-launcher shortcuts, clipboard deletion, smart auto-hiding bar. Fixes: a Wi-Fi switch flipping back by itself, VPN disconnect, Bluetooth device lists collapsing, settings cards for setups with many monitors],
          [#link("https://github.com/NixOS/nixpkgs/pull/513876")[*nixpkgs*] (Linux package collection): updated a shell plugin to its latest version],
          [#link("https://github.com/nix-community/stylix/pull/2431")[*stylix*] (system theming tool): fixed terminal transparency when using the Zellij terminal multiplexer],
          [#link("https://github.com/abenz1267/elephant/pull/228")[*elephant*] (app launcher backend): built a new media-player control plugin],
        )],
      [*EditaCTF 2.0*: Placed 2nd in the flagship cybersecurity competition held by the SNUC Coding Club],
      [*Binary Clash 360 (IIT-M CyStar)*: Top 25 in the qualifying; training on dissecting Linux/Android programs; finals at IIIT-DM],
      [Completed #link("https://github.com/TotalyEnglizLitrate/Advent-of-Code")[*Advent of Code*] #link("https://github.com/TotalyEnglizLitrate/Advent-of-Code/tree/main/2025")[2025] (an annual programming puzzle challenge)],
      [*Volunteer Staff (Helper)*, Python Discord (#link("https://www.pythondiscord.com/")[Site] #bar #link("https://discord.gg/python")[discord.gg/python]): core staff of a large Python community, chosen for quality of help; answer questions and uphold community rules],
      [#link("https://archive.nptel.ac.in/content/noc/NOC25/SEM1/Ecertificates/106/noc25-cs13/Course/NPTEL25CS13S124320441204260818.pdf")[*Compiler Design*] #bar NPTEL - IIT Kharagpur (Apr. 2025): how programming languages are read and run; applying it in #link("https://github.com/TotalyEnglizLitrate/rlox")[rlox] (work in progress), my own Rust version of the Lox language],
    )
  ]
}
