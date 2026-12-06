<div align="center">

<h1>💸 CashFlow</h1>

<h3>Personal Finance · Budget Management · Digital Receipts</h3>

<p>
A native iOS personal finance application combining persistent budget management,
expense tracking, fixed costs and digital receipt organization.
</p>

<p>
  <img src="https://img.shields.io/badge/Swift-5-F05138?style=for-the-badge&logo=swift&logoColor=white" alt="Swift">
  <img src="https://img.shields.io/badge/SwiftUI-Native-007AFF?style=for-the-badge&logo=swift&logoColor=white" alt="SwiftUI">
  <img src="https://img.shields.io/badge/SwiftData-Persistence-10B981?style=for-the-badge" alt="SwiftData">
  <img src="https://img.shields.io/badge/iOS-26%2B-18181B?style=for-the-badge&logo=apple&logoColor=white" alt="iOS">
</p>

<p>
  <img src="https://img.shields.io/badge/Version-1.0-10B981?style=flat-square" alt="Version">
  <img src="https://img.shields.io/badge/Architecture-State--Driven-334155?style=flat-square" alt="Architecture">
  <img src="https://img.shields.io/badge/Dependencies-Native_Frameworks-10B981?style=flat-square" alt="Dependencies">
  <img src="https://img.shields.io/badge/Project-Team_Development-18181B?style=flat-square" alt="Team Project">
</p>

<p>
  <a href="#overview">Overview</a> ·
  <a href="#features">Features</a> ·
  <a href="#architecture">Architecture</a> ·
  <a href="#data-model">Data Model</a> ·
  <a href="#getting-started">Getting Started</a> ·
  <a href="#development-team">Team</a>
</p>

</div>

---

## Overview

CashFlow is a native iOS application designed to organize everyday financial information within a single interface.

Users can create category-based budgets, manage associated expenses, track payment status, maintain a list of fixed monthly costs and store digital copies of receipts.

The project was developed collaboratively during an iOS development bootcamp, with an emphasis on native Apple frameworks, persistent data modeling, reusable interface components and practical financial workflows.

<div align="center">

<table>
<tr>
<td align="center"><h2>4</h2>Application Modules</td>
<td align="center"><h2>4</h2>Persistent Models</td>
<td align="center"><h2>21</h2>Swift Files</td>
<td align="center"><h2>12</h2>Theme Presets</td>
</tr>
<tr>
<td align="center"><h2>1,689</h2>Lines of Swift</td>
<td align="center"><h2>3</h2>Image Sources</td>
<td align="center"><h2>4</h2>Contributors</td>
<td align="center"><h2>1.0</h2>Version</td>
</tr>
</table>

</div>

## Features

<table>
<tr>
<td width="50%" valign="top">

### 💰 Budget Management

- Create category-based budgets
- Edit budget names and planned amounts
- Calculate spending and remaining balances
- Visualize budget utilization
- Delete budgets with confirmation
- Cascade deletion of associated expenses

</td>
<td width="50%" valign="top">

### 💳 Expense Tracking

- Create expenses within budgets
- Edit titles, descriptions and amounts
- Mark expenses as paid or unpaid
- Delete individual expenses
- Automatically update budget totals
- Display amounts in EUR

</td>
</tr>
<tr>
<td width="50%" valign="top">

### 📊 Financial Dashboard

- Combined budget overview
- Total planned spending
- Total recorded expenses
- Remaining available budget
- Circular capacity gauges
- Color-coded spending indicators

</td>
<td width="50%" valign="top">

### 📅 Fixed Monthly Costs

- Maintain recurring-cost records
- Add named monthly expenses
- Alphabetically sorted cost list
- Calculate total monthly obligations
- Delete individual cost records
- Persistent local storage

</td>
</tr>
<tr>
<td width="50%" valign="top">

### 🧾 Digital Receipts

- Create and edit receipt records
- Attach receipt photographs
- Capture images using the camera
- Select images from the photo library
- Import image files
- Store compressed JPEG image data

</td>
<td width="50%" valign="top">

### 🎨 Personalization

- Light and dark appearance
- Twelve selectable theme presets
- Adjustable base font size
- Shared theme management
- Persistent appearance preferences
- Custom animated video splash screen

</td>
</tr>
</table>

---

## Application Navigation

CashFlow organizes its functionality into four primary tabs.

```mermaid
flowchart TD
    A["CashFlow"] --> B["Home"]
    A --> C["Fixed Costs"]
    A --> D["Receipts"]
    A --> E["Settings"]

    B --> F["Budget Overview"]
    F --> G["Budget Details"]
    F --> H["Create Budget"]
    G --> I["Create Expense"]
    G --> J["Edit Expenses"]

    C --> K["Monthly Cost List"]
    K --> L["Add Fixed Cost"]

    D --> M["Receipt List"]
    M --> N["Create Receipt"]
    M --> O["Edit Receipt"]

    E --> P["Appearance"]
    E --> Q["Theme"]
    E --> R["Font Size"]
```

| Tab | Responsibility |
|---|---|
| Home | Budget overview, financial metrics and expense management |
| Fixed Costs | Monthly financial obligations and aggregated costs |
| Receipts | Digital receipt creation, editing and image storage |
| Settings | Persistent application appearance preferences |

The application interface primarily uses German labels.

---

## Architecture

CashFlow uses a state-driven SwiftUI architecture with SwiftData-backed model classes and shared application preferences.

Rather than introducing external state-management frameworks, the project uses Apple's native observation, environment and persistence mechanisms.

```mermaid
flowchart TB
    A["Application Entry Point"]

    A --> B["Video Splash Screen"]
    A --> C["CashFlowTabView"]
    A --> D["ThemeManager"]
    A --> E["SwiftData Model Container"]

    C --> F["Budget Module"]
    C --> G["Fixed Cost Module"]
    C --> H["Receipt Module"]
    C --> I["Settings Module"]

    F --> J["Model Context / Query"]
    G --> J
    H --> J

    J --> E
    E --> K[("Local Persistent Store")]

    I --> D
    D --> C
    I --> L[("UserDefaults")]
    D --> L

    H --> M["PhotosUI / UIKit / File Import"]
```

### Architectural Responsibilities

| Layer | Responsibility |
|---|---|
| Application | Initializes the model container, theme manager and launch experience |
| Models | Defines persistent financial entities and computed values |
| Views | Presents financial information and manages user interactions |
| Model Context | Inserts, updates and deletes persistent records |
| Query | Provides reactive access to stored model collections |
| Theme Manager | Coordinates shared appearance preferences |
| System Integration | Handles media selection, camera access and video playback |

### State Management

| SwiftUI Mechanism | Usage |
|---|---|
| `@State` | Local form values, sheet visibility and editing state |
| `@StateObject` | Application-wide theme manager ownership |
| `@Published` | Observable theme updates |
| `@EnvironmentObject` | Shared theme access across views |
| `@Environment` | SwiftData model context and modal dismissal |
| `@Query` | Reactive retrieval of persistent records |
| `@AppStorage` | Persistent user interface preferences |
| `@FocusState` | Keyboard focus and dismissal |
| `Binding` | Direct editing of persistent model properties |

---

## Data Model

The application registers four persistent SwiftData entities:

- `Budget`
- `Expense`
- `MonthlyCost`
- `Recipt`

The original `Recipt` spelling is retained in the source code.

```mermaid
erDiagram
    BUDGET ||--o{ EXPENSE : contains

    BUDGET {
        UUID id
        String name
        Double plannedAmount
    }

    EXPENSE {
        UUID id
        String title
        Double amount
        String info
        Bool isPaid
    }

    MONTHLY_COST {
        UUID id
        String name
        Double amount
    }

    RECEIPT {
        String title
        Double amount
        Data imageData
    }
```

The fixed-cost and receipt entities are independent of the budget-expense relationship.

### Model Container

All four models are registered at the application level:

```swift
.modelContainer(for: [
    Budget.self,
    Expense.self,
    Recipt.self,
    MonthlyCost.self
])
```

This provides the application views with access to a shared SwiftData persistence environment.

### Budget and Expense Relationship

Budgets own a collection of associated expenses.

```swift
@Relationship(deleteRule: .cascade)
var expenses: [Expense] = []
```

Each expense maintains an inverse relationship to its parent budget.

```swift
@Relationship(inverse: \Budget.expenses)
var budget: Budget
```

The cascade deletion rule ensures that deleting a budget also removes its associated expense records.

### Persistent Entities

| Entity | Stored Information | Purpose |
|---|---|---|
| Budget | Identifier, name, planned amount, expenses | Category-based financial planning |
| Expense | Identifier, title, amount, description, budget, payment status | Individual spending records |
| MonthlyCost | Identifier, name, amount | Fixed monthly obligations |
| Recipt | Title, amount, optional image data | Digital receipt organization |

---

## Budget Management

### Financial Calculations

Budget totals are derived directly from associated expense records rather than stored as redundant values.

```swift
var totalSpent: Double {
    expenses.reduce(0) { $0 + $1.amount }
}

var remainingAmount: Double {
    plannedAmount - totalSpent
}
```

The dashboard aggregates these values across all budgets.

```swift
var totalBudget: Double {
    budgets.reduce(0) { $0 + $1.plannedAmount }
}

var totalExpenses: Double {
    budgets.reduce(0) { $0 + $1.totalSpent }
}

var totalRemaining: Double {
    totalBudget - totalExpenses
}
```

### Illustrative Financial Overview

| Category | Planned | Expenses | Remaining |
|---|---:|---:|---:|
| Groceries | €400 | €275 | €125 |
| Transportation | €150 | €90 | €60 |
| Entertainment | €200 | €120 | €80 |
| **Total** | **€750** | **€485** | **€265** |

```mermaid
pie showData
    title Illustrative Budget Allocation
    "Recorded Expenses" : 485
    "Remaining Budget" : 265
```

These values illustrate the calculation logic and are not bundled application data.

### Budget Utilization

Progress values are normalized to the range from zero to one.

```swift
guard budget.plannedAmount > 0 else {
    return 0
}

return min(
    max(budget.totalSpent / budget.plannedAmount, 0),
    1
)
```

The interface uses circular gauges and linear progress indicators to communicate spending.

| Indicator | Behavior |
|---|---|
| Blue | Planned budget overview |
| Orange | Overall recorded spending below the warning threshold |
| Green | Available funds and normal budget utilization |
| Red | High utilization, low remaining funds or overspending |

The budget progress indicator changes to red at 90% utilization.

### CRUD Operations

| Operation | Budget | Expense |
|---|:---:|:---:|
| Create | ✓ | ✓ |
| Read | ✓ | ✓ |
| Update | ✓ | ✓ |
| Delete | ✓ | ✓ |

Budget deletion requires confirmation, while individual expenses can be removed using swipe actions.

### Inline Editing

The budget detail screen provides an editing mode that connects text fields directly to persistent model properties through custom bindings.

```swift
Binding(
    get: { budget.plannedAmount },
    set: {
        budget.plannedAmount = $0
        try? context.save()
    }
)
```

The same pattern is used for expense titles, descriptions and amounts.

### Payment Status

Expenses include a persistent Boolean payment state.

```swift
var isPaid: Bool = false
```

Users can toggle this state directly from the expense list.

Paid expenses are visually distinguished using checkmark icons, muted text and strikethrough styling.

Both paid and unpaid expenses contribute to budget totals. The payment state is an organizational indicator rather than a separate accounting calculation.

---

## Fixed Monthly Costs

The fixed-cost module provides an independent overview of recurring financial obligations.

```swift
@Query(sort: \MonthlyCost.name)
private var costs: [MonthlyCost]

var totalCosts: Double {
    costs.reduce(0) { $0 + $1.amount }
}
```

Users can add named cost records with monetary amounts, review the alphabetically sorted list and remove individual records.

The module supports creation, retrieval and deletion. It does not currently implement an editing workflow, automated recurring transactions or payment scheduling.

---

## Digital Receipt Management

The receipt module combines persistent financial records with native iOS media integration.

### Supported Image Sources

<table>
<tr>
<td align="center" width="33%">

<h3>📷 Camera</h3>

UIKit camera integration through `UIImagePickerController`.

</td>
<td align="center" width="33%">

<h3>🖼️ Photo Library</h3>

Native image selection through `PhotosPicker`.

</td>
<td align="center" width="33%">

<h3>📁 Files</h3>

Image import through the SwiftUI file importer.

</td>
</tr>
</table>

### Receipt Creation Workflow

```mermaid
flowchart TD
    A["Create Receipt"] --> B["Enter Title and Amount"]
    B --> C{"Attach Image?"}

    C -->|Camera| D["CameraPicker"]
    C -->|Photo Library| E["PhotosPicker"]
    C -->|Image File| F["File Importer"]
    C -->|No Image| I["Create Receipt Model"]

    D --> G["UIImage"]
    E --> G
    F --> G

    G --> H["JPEG Compression"]
    H --> I

    I --> J["Insert into Model Context"]
    J --> K[("SwiftData Storage")]
    K --> L["Receipt List"]
```

### Asynchronous Photo Loading

Photo library selections are loaded asynchronously using Swift concurrency.

```swift
Task {
    if let data = try? await newItem?.loadTransferable(
        type: Data.self
    ),
    let uiImage = UIImage(data: data) {
        selectedImage = uiImage
    }
}
```

### Image Persistence

Selected images are converted to JPEG data before being stored with the receipt.

```swift
let imageData = selectedImage?.jpegData(
    compressionQuality: 0.7
)
```

The image data is optional, allowing receipt records to be created without an attached photograph.

### UIKit Interoperability

The camera interface is integrated into SwiftUI through a custom representable component.

```swift
struct CameraPicker: UIViewControllerRepresentable {
    @Environment(\.dismiss) private var dismiss
    @Binding var image: UIImage?

    // UIKit controller and coordinator implementation
}
```

A coordinator implements the UIKit image-picker delegate protocols and transfers selected images back to SwiftUI through a binding.

When a camera is unavailable, the controller falls back to the photo library.

### Receipt Operations

| Operation | Implementation |
|---|---|
| Create | Title, amount and optional image |
| Read | Sorted list with image thumbnails |
| Update | Edit title, amount and replace image |
| Delete | Swipe-to-delete action |
| Image preview | UIImage decoding from stored binary data |

Receipt amounts are stored independently and are not automatically included in budget calculations.

The module stores manually entered receipt information. It does not perform OCR, automatic transaction extraction or cloud uploads.

---

## Appearance and Theme System

CashFlow includes a centralized appearance system built around `ThemeManager` and `AppTheme`.

```mermaid
flowchart LR
    A["SettingsView"] --> B["AppStorage"]
    A --> C["ThemeManager"]
    B --> C
    C --> D["Published AppTheme"]
    D --> E["EnvironmentObject"]
    E --> F["CashFlowTabView"]
    F --> G["Application Interface"]
```

### Theme Model

```swift
struct AppTheme {
    let textColor: Color
    let tintColor: Color
}
```

The theme manager publishes the currently selected theme.

```swift
class ThemeManager: ObservableObject {
    @AppStorage("selectedTheme")
    private var selectedTheme: String = "light"

    @Published var currentTheme: AppTheme = .light
}
```

### Available Presets

| Preset | Accent Color |
|---|---|
| Standard | Blue |
| Light | Blue |
| Blue | Blue |
| Cyan | Cyan |
| Mint | Mint |
| Green | Green |
| Teal | Teal |
| Indigo | Indigo |
| Purple | Purple |
| Pink | Pink |
| Orange | Orange |
| Red | Red |

The twelve selectable presets include three options sharing the same blue accent.

### Persistent Preferences

| Storage Key | Default | Purpose |
|---|---|---|
| `darkmode` | `false` | Preferred light or dark appearance |
| `fontsize` | `14.0` | Base application font size |
| `selectedTheme` | `light` | Selected theme preset |

The font-size setting provides a range from 14 to 22 points. Explicit font modifiers in individual views may override the shared base size.

---

## Custom Launch Experience

CashFlow includes a bundled MP4 splash animation implemented with AVKit.

The launch experience uses:

- `AVPlayer` for video playback
- `VideoPlayer` for SwiftUI integration
- Geometry-based video positioning
- Muted playback
- Animated opacity transitions
- Playback completion notifications
- A fallback when the video resource is missing

```mermaid
flowchart TD
    A["Application Launch"] --> B{"Video Resource Available?"}

    B -->|Yes| C["Initialize AVPlayer"]
    C --> D["Play Muted Splash Animation"]
    D --> E["Playback Completion"]

    B -->|No| F["Short Fallback Delay"]

    E --> G["Fade Out Splash"]
    F --> G

    G --> H["Reveal Main Tab Interface"]
```

The splash video is located at:

```text
Projektwoche1/Splash Screen/CashFlow Splash.mp4
```

The fallback handles a missing video resource. Playback failures after initialization are not explicitly handled.

---

## Logging and Developer Utilities

The application includes a centralized logging utility based on Apple's unified logging framework.

```swift
enum AppLog {
    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "CashFlow",
        category: "App"
    )
}
```

Log messages include ISO 8601 timestamps with fractional seconds.

Logged events include application launch, record creation, receipt editing and record deletion.

A reusable keyboard toolbar modifier is also provided:

```swift
extension View {
    func keyboardDoneToolbar(
        action: @escaping () -> Void
    ) -> some View {
        toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done", action: action)
            }
        }
    }
}
```

This modifier is shared across multiple financial input forms.

---

## Technology Stack

| Technology | Purpose |
|---|---|
| Swift | Application logic and data modeling |
| SwiftUI | Declarative native user interface |
| SwiftData | Local persistence and model relationships |
| Foundation | UUIDs, formatting and data processing |
| UIKit | Camera controller and image interoperability |
| PhotosUI | Native photo library selection |
| AVKit | Splash video playback |
| OSLog | Structured application logging |
| UserDefaults | Persistent appearance preferences |
| Swift Concurrency | Asynchronous image loading |
| Xcode | Development, previews and application builds |

No external package dependencies are identified in the project configuration.

### Build Configuration

| Property | Value |
|---|---|
| Application Version | 1.0 |
| Platform | iOS |
| Target Deployment Version | iOS 26.0 |
| Swift Language Mode | 5.0 |
| Device Family | iPhone |
| Project File | `Projektwoche1.xcodeproj` |
| Build Scheme | `Projektwoche1` |

The project-level deployment setting is iOS 18.0, while the application target explicitly requires iOS 26.0.

---

## Project Structure

```text
CashFlow/
├── Projektwoche1.xcodeproj/
├── Projektwoche1/
│   ├── Projektwoche1App.swift
│   │
│   ├── Models/
│   │   ├── Budget.swift
│   │   ├── Expense.swift
│   │   ├── MonthlyCost.swift
│   │   ├── Recipt.swift
│   │   ├── AppTheme.swift
│   │   ├── ThemeManager.swift
│   │   └── AppLog.swift
│   │
│   ├── Views/
│   │   ├── CashFlowTabView.swift
│   │   ├── SplashScreenView.swift
│   │   │
│   │   └── SubViews/
│   │       ├── BudgetListView.swift
│   │       ├── BudgetDetailView.swift
│   │       ├── AddBudgetView.swift
│   │       ├── ExpenseAddView.swift
│   │       ├── ProgressView.swift
│   │       ├── MontlyCostView.swift
│   │       ├── MontlyAddView.swift
│   │       ├── ReciptListView.swift
│   │       ├── ReciptAddView.swift
│   │       ├── ReciptEditView.swift
│   │       └── SettingsView.swift
│   │
│   ├── Splash Screen/
│   │   └── CashFlow Splash.mp4
│   │
│   ├── ReadMe Assets/
│   └── Preview Content/
│
├── .gitignore
└── README.md
```

Original source filenames are preserved to maintain the historical project structure.

---

## Engineering Concepts

The collaborative implementation demonstrates practical experience with:

| Concept | Application |
|---|---|
| Relational Data Modeling | One-to-many budget and expense relationships |
| Referential Integrity | Cascade deletion of associated expenses |
| Persistent CRUD | Creation, retrieval, editing and deletion |
| Reactive Data Access | SwiftData queries and model observation |
| Declarative UI | State-driven SwiftUI interfaces |
| Shared Application State | Environment-based theme management |
| Custom Bindings | Inline editing of persistent properties |
| Collection Processing | Financial aggregation and sorting |
| Native Media Integration | Camera, photo library and file importing |
| Framework Interoperability | UIKit controllers embedded in SwiftUI |
| Asynchronous Programming | Photo loading through async/await |
| Binary Data Persistence | JPEG image storage |
| Application Lifecycle | Video-based launch experience |
| User Preferences | Persistent theme and appearance settings |
| Developer Tooling | Unified logging and reusable view modifiers |

---

## Getting Started

### Requirements

- macOS with a compatible Xcode installation
- Xcode 26 or newer
- iOS 26 SDK
- iPhone simulator or compatible physical device

### Clone the Repository

```bash
git clone https://github.com/arj4ng/CashFlow.git
cd CashFlow
```

### Open the Project

```bash
open Projektwoche1.xcodeproj
```

Select the `Projektwoche1` scheme and an iOS 26-compatible simulator, then press:

**Command + R**

A physical device is recommended for testing camera functionality.

Camera and photo library usage descriptions should be verified in the target configuration before testing the UIKit image picker.

### Suggested Manual Verification

| Workflow | Expected Behavior |
|---|---|
| Create a budget | Budget appears in the overview |
| Add an expense | Spending and remaining values update |
| Edit an expense | Updated properties appear in the detail view |
| Toggle payment status | Payment indicator changes |
| Delete a budget | Confirmation appears and associated expenses are removed |
| Add a fixed cost | Monthly cost total updates |
| Create a receipt | Receipt appears in the sorted list |
| Attach a photograph | Image thumbnail appears in the receipt list |
| Change theme | Shared interface accent updates |
| Restart application | Saved records and preferences remain available |

These are suggested verification steps, not an automated test report.

---

## Development Team

CashFlow was developed collaboratively as an iOS bootcamp team project in March 2026.

<div align="center">

<table>
<tr>
<td align="center" width="25%">
  <img src="Projektwoche1/ReadMe%20Assets/arjang.jpeg" width="100" alt="Arjang Khademi"><br>
  <strong>Arjang Khademi</strong><br>
  <a href="https://github.com/arj4ng">@arj4ng</a>
</td>
<td align="center" width="25%">
  <img src="Projektwoche1/ReadMe%20Assets/Alisan.png" width="100" alt="Alisan"><br>
  <strong>Alisan</strong><br>
  <a href="https://github.com/AlisanAys">@AlisanAys</a>
</td>
<td align="center" width="25%">
  <img src="Projektwoche1/ReadMe%20Assets/Hendrik.png" width="100" alt="Hendrik"><br>
  <strong>Hendrik</strong><br>
  <a href="https://github.com/hendrikp90">@hendrikp90</a>
</td>
<td align="center" width="25%">
  <img src="Projektwoche1/ReadMe%20Assets/Nils.jpeg" width="100" alt="Nils"><br>
  <strong>Nils</strong><br>
  <a href="https://github.com/Nils-ui">@Nils-ui</a>
</td>
</tr>
</table>

</div>

This repository preserves the collaborative project as part of Arjang Khademi's development portfolio.

The available Git history contains an imported project snapshot rather than the complete original collaborative development history. Individual commit counts in this repository therefore do not represent the contributions of each team member.

---

## Future Improvements

Potential extensions include:

- Decimal-based monetary storage and calculations
- Comprehensive financial input validation
- User-facing persistence error handling
- Editing support for fixed monthly costs
- Date-based financial reporting
- Monthly budget periods
- Receipt-to-expense relationships
- Receipt OCR and automatic information extraction
- Financial charts using Swift Charts
- Secure handling of sensitive log information
- Improved image import error handling
- Camera permission and playback failure handling
- Automated unit and integration tests
- Accessibility and Dynamic Type improvements
- Data export and backup functionality

---

## Project Scope

CashFlow is an educational personal finance management prototype.

The application focuses on native iOS development, persistent relational data, practical user interfaces and system framework integration.

It does not connect to banking services, process financial transactions or provide financial advice.

Financial amounts are currently stored using floating-point values, and the implementation does not provide production-grade accounting guarantees.

The historical source code and collaborative authorship have been preserved.

---

<div align="center">

<h3>CashFlow</h3>

<p>Native iOS Development · Financial Data · Collaborative Engineering</p>

<p>
  Portfolio repository maintained by
  <a href="https://github.com/arj4ng"><strong>Arjang Khademi</strong></a>
</p>

<p>
  <img src="https://img.shields.io/badge/Built_with-SwiftUI-007AFF?style=for-the-badge&logo=swift&logoColor=white" alt="SwiftUI">
  <img src="https://img.shields.io/badge/Powered_by-SwiftData-10B981?style=for-the-badge" alt="SwiftData">
</p>

</div>
