# C# Backend Development — Workspace & Roadmap

A C# / .NET 10 development setup for Kiro / VS Code on Windows.

---

## Prerequisites

- **.NET SDK** — download from https://dotnet.microsoft.com/download
- Verify: `dotnet --version` (this workspace targets **net10.0**)

---

## Extensions

Kiro uses **Open VSX** — not the Microsoft Marketplace. All extensions below are verified on Open VSX.

### Keep / Install

| Extension | Version | Purpose |
|---|---|---|
| `muhammad-sammy.csharp` | v2.145 | IntelliSense, Roslyn LSP, debugging via NetCoreDbg (MIT) |
| `usernamehw.errorlens` | v3.28 | Inline compiler errors/warnings next to the line |
| `tintoy.msbuild-project-tools` | v0.6.5 | `.csproj` IntelliSense + `<PackageReference>` NuGet autocomplete |
| `EditorConfig.EditorConfig` | v0.18.2 | `.editorconfig` file support |
| `jakubkozera.csharp-dev-tools` | v1.8.1 | Solution Explorer, file templates, NuGet UI, Code Lens, test runner |
| `jakubkozera.ms-sql-manager` | v0.20.4 | SQL / PostgreSQL query runner + DB explorer (Phase 2+) |
| `ms-dotnettools.vscode-dotnet-runtime` | v3.1.0 | Required dependency of `tintoy.msbuild-project-tools` |
| `gruntfuggly.todo-tree` | v0.0.215 | Highlights and navigates TODO / FIXME / NOTE comments |
| `streetsidesoftware.code-spell-checker` | v4.5.6 | Spell check in comments, strings, and identifiers |

### Disable (workspace-level)

| Extension | Reason |
|---|---|
| `formulahendry.code-runner` | Runs `.cs` files directly without a project — bypasses `dotnet build` and gives misleading output. Use `Ctrl+Shift+B` / `F5` instead. Right-click → Disable (Workspace). |

### Uninstall

| Extension | Reason |
|---|---|
| `dotnetdev-kr-custom.csharp` | Duplicate C# extension — conflicts with `muhammad-sammy.csharp` |
| `ms-dotnettools.csharp` | Microsoft Marketplace only, not on Open VSX |
| `ms-dotnettools.csdevkit` | Microsoft Marketplace only + requires Visual Studio subscription |
| `ms-dotnettools.vscodeintellicode-csharp` | Depends on csdevkit — useless without it |

### Note on `muhammad-sammy.csharp`

This is the free/libre fork of Microsoft's official C# extension. It replaces the proprietary
debugger with Samsung's MIT-licensed **NetCoreDbg**. It's the correct choice for Kiro and any
non-Microsoft VS Code fork. Open VSX page: https://open-vsx.org/extension/muhammad-sammy/csharp

### Note on terminal

All projects use `"console": "externalTerminal"` — pressing `F5` opens a real Windows
cmd window. This correctly handles both output (`Console.WriteLine`) and input
(`Console.ReadLine`). The integrated terminal in Kiro does not forward stdin, so
programs waiting for user input would hang.

---

## Folder Structure

C# is **project-based** — each program lives in its own folder with a `.csproj` file.
Folders without a `.csproj` are topic buckets; add individual projects inside them as you progress.
Numbers keep the learning sequence visible in the file explorer.

```
CSharp/
├── .vscode/
│   ├── settings.json               ← workspace editor + C# LSP settings
│   └── extensions.json             ← install/disable/uninstall guide
│
├── CSharp_Programs/
│   │
│   ├── 01_Basics/                  ← C# language fundamentals
│   │   ├── 01_Intro/               ← first program (has .csproj + .vscode/)
│   │   ├── 02_HelloWorld/          ← starter project  (has .csproj + .vscode/)
│   │   ├── 03_Variables/
│   │   ├── 04_DataTypes/
│   │   ├── 05_Operators/
│   │   ├── 06_ControlFlow/
│   │   ├── 07_Loops/
│   │   ├── 08_Methods/
│   │   └── 09_Arrays/
│   │
│   ├── 02_OOP/                     ← object-oriented programming
│   │   ├── 01_Classes/
│   │   ├── 02_Encapsulation/
│   │   ├── 03_Inheritance/
│   │   ├── 04_Polymorphism/
│   │   ├── 05_Abstraction/
│   │   └── 06_Interfaces/
│   │
│   ├── 03_Collections/             ← List, Dictionary, HashSet, Stack, Queue
│   ├── 04_LINQ/                    ← queries, projections, aggregates
│   ├── 05_ExceptionHandling/       ← try/catch/finally, custom exceptions
│   ├── 06_DelegatesEventsLambda/   ← Func, Action, events, lambdas
│   ├── 07_AsyncAwait/              ← Task, async/await, cancellation tokens
│   ├── 08_FileIO/                  ← StreamReader/Writer, File, Path, JSON
│   ├── 09_Generics/                ← generic classes, methods, constraints
│   │
│   ├── 10_DSA/                     ← data structures & algorithms
│   │   ├── 01_Arrays/
│   │   ├── 02_LinkedList/
│   │   ├── 03_Stack/
│   │   ├── 04_Queue/
│   │   ├── 05_Trees/
│   │   ├── 06_Graphs/
│   │   ├── 07_Sorting/
│   │   └── 08_Searching/
│   │
│   ├── 11_WebAPI/                  ← ASP.NET Core Web API + Minimal APIs
│   ├── 12_EFCore/                  ← Entity Framework Core + PostgreSQL
│   ├── 13_Authentication/          ← JWT, Identity, auth middleware
│   ├── 14_Testing/                 ← xUnit / NUnit test projects
│   │
│   └── 15_Projects/                ← complete end-to-end projects
│       ├── 01_ConsoleApps/         ← calculator, bank system, student mgmt
│       ├── 02_WebAPI/              ← notes API, blog API, e-commerce backend
│       └── 03_FullStack/           ← microservices, Kubernetes deployments
│
├── newcs.cmd                       ← helper: newcs <Category> <ProjectName>
├── .gitignore
└── README.md
```

Each project that you run/debug needs its own `.vscode/tasks.json` and
`.vscode/launch.json` — **not** at the workspace root — because the `.csproj`
path and output DLL name differ per project.

---

## Creating a New Program

Use `newcs.cmd` — it creates the project folder, `.csproj`, `Program.cs`,
and both `.vscode/tasks.json` and `.vscode/launch.json` in one command.

### Setup (one time)

Add the workspace root to your system PATH so `newcs` works from any terminal,
or just run it with its full path. The simplest approach — open a terminal in
the workspace root and call it directly:

```cmd
newcs <Category> <ProjectName>
```

### Usage

```cmd
newcs Basics      Calculator
newcs OOP         BankSystem
newcs AsyncAwait  DownloadDemo
newcs DSA         BinarySearch
newcs WebAPI      NotesAPI
```

Category names are case-insensitive and do **not** need the number prefix:

| You type | Folder created in |
|---|---|
| `Basics` | `CSharp_Programs\01_Basics\` |
| `OOP` | `CSharp_Programs\02_OOP\` |
| `Collections` | `CSharp_Programs\03_Collections\` |
| `LINQ` | `CSharp_Programs\04_LINQ\` |
| `ExceptionHandling` | `CSharp_Programs\05_ExceptionHandling\` |
| `DelegatesEventsLambda` | `CSharp_Programs\06_DelegatesEventsLambda\` |
| `AsyncAwait` | `CSharp_Programs\07_AsyncAwait\` |
| `FileIO` | `CSharp_Programs\08_FileIO\` |
| `Generics` | `CSharp_Programs\09_Generics\` |
| `DSA` | `CSharp_Programs\10_DSA\` |
| `WebAPI` | `CSharp_Programs\11_WebAPI\` |
| `EFCore` | `CSharp_Programs\12_EFCore\` |
| `Authentication` | `CSharp_Programs\13_Authentication\` |
| `Testing` | `CSharp_Programs\14_Testing\` |
| `Projects` | `CSharp_Programs\15_Projects\` |

### What newcs creates

```
01_Basics\Calculator\
├── Calculator.csproj        ← net10.0, RootNamespace, AssemblyName set
├── Program.cs               ← default Hello World entry point
└── .vscode\
    ├── tasks.json           ← build / run / clean tasks (Ctrl+Shift+B = build)
    └── launch.json          ← Run and Debug configs (F5 = run with debugger)
```

### After running newcs

1. Open the new `Program.cs` in Kiro
2. Write your code
3. Press `F5` to build and run with the debugger
4. Press `Ctrl+Shift+B` to build only

> **Note:** `newcs` is a creator, not a runner. To run from the terminal:
> ```cmd
> dotnet run --project CSharp_Programs\01_Basics\Calculator\Calculator.csproj
> ```

---

## Everyday Workflow

| Goal | How |
|---|---|
| Quick run (no debug) | `dotnet run` from inside the project folder |
| Build only | `Ctrl+Shift+B` |
| Debug with breakpoints | `F5` |
| Clean build output | Run the `clean` task from Command Palette |

---

## C# Backend Roadmap

### Learning Order

```
C# Fundamentals
      ↓
OOP
      ↓
Collections + LINQ
      ↓
Exception Handling
      ↓
Delegates, Events & Lambda
      ↓
Async / Await
      ↓
.NET CLI
      ↓
Git & GitHub
      ↓
SQL + PostgreSQL
      ↓
Entity Framework Core
      ↓
ASP.NET Core Web API
      ↓
Dependency Injection
      ↓
Authentication + JWT
      ↓
Logging + Validation
      ↓
Testing
      ↓
Redis
      ↓
Docker
      ↓
Docker Compose
      ↓
CI/CD (GitHub Actions)
      ↓
Kubernetes
      ↓
Clean Architecture
      ↓
Microservices
      ↓
Cloud (Azure / AWS)
      ↓
Production Deployment
```

### Topic Index

```
00  Introduction & Environment Setup
01  C# Fundamentals
02  OOP
03  Collections
04  LINQ
05  Exception Handling
06  Delegates, Events & Lambda
07  Async / Await
08  File I/O
09  Generics
10  Reflection & Attributes
11  .NET CLI
12  Git & GitHub
13  SQL
14  PostgreSQL
15  Entity Framework Core
16  ASP.NET Core
17  Minimal APIs
18  Web API
19  Authentication
20  Authorization
21  JWT
22  Dependency Injection
23  Configuration
24  Logging
25  Validation
26  Testing
27  Redis
28  Docker
29  Docker Compose
30  CI/CD
31  Kubernetes
32  Clean Architecture
33  Design Patterns
34  Microservices
35  Messaging (RabbitMQ)
36  Azure
37  AWS
38  Performance
39  Security
40  Interview Questions & Project Ideas
```

---

## Docker, CI/CD & Kubernetes

### Docker

Packages your app + runtime + dependencies into a portable container.

```
ASP.NET Core API + .NET Runtime + Libraries
              ↓
         Docker Image
              ↓
        Runs Anywhere
```

### CI — Continuous Integration

On every `git push`:
```
Git Push → Build → Run Tests → Build Docker Image
```
Popular tools: GitHub Actions, GitLab CI, Jenkins, Azure DevOps

### CD — Continuous Delivery / Deployment

```
Push Code → Tests Pass → Build Docker Image → Deploy to Server
```

### Kubernetes

Manages many containers at scale.

```
User Traffic
     ↓
Kubernetes
 ├── Container 1
 ├── Container 2
 └── Container N   (auto-scaled, load-balanced, self-healing)
```

### Full Industry Flow

```
VS Code → Git → GitHub → CI/CD → Docker Image
              → Container Registry → Kubernetes → AWS / Azure / GCP
```

---

## Phased Learning Plan

| Phase | Topics |
|---|---|
| Phase 1 | C# Fundamentals, OOP, LINQ, ASP.NET Core Web API |
| Phase 2 | Entity Framework Core, PostgreSQL, Docker, Docker Compose |
| Phase 3 | Git, GitHub, CI/CD (GitHub Actions), Unit Testing, Redis |
| Phase 4 | Kubernetes, Microservices, Azure/AWS, Monitoring & Logging |

**Rule:** Do not learn everything at once. Each step builds on the previous one.

---

## Projects Along the Way

| Stage | Project |
|---|---|
| C# Basics | Calculator, Banking System, Student Management |
| OOP | Library Management System |
| LINQ | Employee Management |
| SQL | Inventory System |
| EF Core | Blog API |
| ASP.NET Core | Notes API |
| Authentication | User Login API |
| Docker | Containerized API |
| Redis | Caching Demo |
| Clean Architecture | E-Commerce Backend |
| Microservices | E-Commerce Services |
| Kubernetes | Deploy Microservices Cluster |

---

## Estimated Timeline

| Phase | Time |
|---|---|
| C# Fundamentals | 2–3 weeks |
| OOP + Collections + LINQ | 2 weeks |
| SQL + PostgreSQL | 1–2 weeks |
| EF Core | 1 week |
| ASP.NET Core Web API | 3 weeks |
| Authentication + JWT | 1 week |
| Docker | 1 week |
| CI/CD | 1 week |
| Kubernetes | 2 weeks |
| Clean Architecture | 2 weeks |
| Microservices | 3 weeks |
| Cloud Deployment | 2 weeks |

**Total: ~4–6 months** with consistent study and project work.

---

## Skills You'll Gain

C# · .NET CLI · OOP · Data Structures · LINQ · Async Programming ·
REST APIs · Entity Framework Core · PostgreSQL · Authentication & Authorization ·
JWT · Dependency Injection · Logging · Testing · Docker · Docker Compose ·
Git & GitHub · CI/CD · Kubernetes · Redis · Clean Architecture ·
Microservices · Azure/AWS Deployment
