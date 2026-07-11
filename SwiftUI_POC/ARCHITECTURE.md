# SwiftUI POC - Clean Architecture Guide

## Architecture Layers

### 1. **Presentation Layer** (`Presentation/`)

**Responsibility**: UI and user interaction

**Components**:
- **Views**: Full-screen UI components
  - `HomeView` - Main landing page
  - `ProductListView` - All products with search
  - `ProductDetailView` - Individual product
  - `CartView` - Shopping cart
  - `LoginView` - Authentication
  - `CheckoutView` - Order confirmation

- **Components**: Reusable UI elements
  - `ProductCardView` - Product display card

- **ViewModels**: State management
  - `ProductViewModel` - Product operations
  - `CartViewModel` - Cart operations

**Key Principles**:
- Views are simple and reactive
- No business logic in views
- Use @StateObject for ViewModels
- Bind to @Published properties

### 2. **Business Logic Layer** (`Presentation/ViewModels/`)

**Responsibility**: State management and use cases

**Components**:
- `ProductViewModel`
  - Fetch products
  - Search/filter
  - Handle loading/error states

- `CartViewModel`
  - Add/remove items
  - Calculate totals
  - Persist cart

**Key Principles**:
- Extend `ObservableObject`
- Use `@Published` for observable properties
- Call repository methods
- Handle errors gracefully

### 3. **Domain Layer** (`Data/Repositories/`)

**Responsibility**: Data access abstraction

**Components**:
- `IProductRepository` - Protocol
- `ProductRepository` - Implementation
- `ICartRepository` - Protocol
- `CartRepository` - Implementation

**Key Principles**:
- Define protocols for interfaces
- Implement business rules
- Orchestrate data sources
- Provide clean API to ViewModels

### 4. **Data Layer** (`Data/`)

**Responsibility**: Data sources and models

**Components**:

**Models** (`Data/Models/`)
- `ProductModel.swift` - Product data
- `CartItemModel.swift` - Cart item data
- `UserModel.swift` - User authentication

**Data Sources**:
- **Remote** (`Data/APIClient.swift`)
  - HTTP requests
  - JSON parsing
  - Error handling

- **Local** (`Data/Local/`)
  - `CartStorage.swift` - Cart persistence
  - `ProductCache.swift` - Product caching
  - Cache expiration

**Key Principles**:
- Models implement `Codable`
- Use `Identifiable` for collections
- Implement `Hashable` for navigation
- Handle encoding/decoding

## Data Flow Architecture

### Request Flow
```
User Interaction
    ↓
View calls ViewModel method
    ↓
ViewModel calls Repository method
    ↓
Repository checks connectivity
    ├─ Online → APIClient → Parse JSON → Return
    └─ Offline → Cache → Return (or error)
    ↓
ViewModel updates @Published properties
    ↓
SwiftUI re-renders View
    ↓
User sees updated UI
```

### Error Flow
```
Error in any layer
    ↓
Convert to custom error type
    ↓
Propagate to ViewModel
    ↓
ViewModel stores in @Published errorMessage
    ↓
View displays error to user
    ↓
User can retry
```

## Design Patterns

### 1. **MVVM Pattern**
```swift
// Model
struct Product: Identifiable, Codable {}

// ViewModel
class ProductViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var isLoading = false
    
    func fetchProducts() async { }
}

// View
struct ProductListView: View {
    @StateObject private var viewModel = ProductViewModel()
    
    var body: some View {
        List(viewModel.products) { product in
            Text(product.name)
        }
    }
}
```

### 2. **Repository Pattern**
```swift
protocol IProductRepository {
    func getProducts() async throws -> [Product]
}

class ProductRepository: IProductRepository {
    func getProducts() async throws -> [Product] {
        // Implementation with data source abstraction
    }
}
```

### 3. **Dependency Injection**
```swift
class ProductViewModel: ObservableObject {
    private let repository: IProductRepository
    
    init(repository: IProductRepository) {
        self.repository = repository
    }
}
```

### 4. **Coordinator Pattern**
```swift
class AppCoordinator: ObservableObject {
    @Published var navigationPath = NavigationPath()
    
    func navigate(to: NavigationDestination) {
        navigationPath.append(to)
    }
}
```

## Networking Architecture

### APIClient Features
- Generic methods for type-safe requests
- Automatic JSON encoding/decoding
- Request logging
- Error handling
- Timeout configuration
- Async/await support

### Error Handling
```swift
enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingError(Error)
    case unknown(Error)
}
```

## Caching Strategy

### ProductCache
- Stores products in UserDefaults
- 24-hour expiration
- Automatic cleanup on expiration
- Fallback for offline mode

### CartStorage
- Persistent cart across sessions
- JSON serialization
- Always available

## State Management

### Using @StateObject
```swift
struct ContentView: View {
    @StateObject private var viewModel = ProductViewModel()
    
    var body: some View {
        // Observes changes to @Published properties
    }
}
```

### Using @EnvironmentObject
```swift
// Inject globally
let cartViewModel = CartViewModel()

window.rootViewController = UIHostingController(
    rootView: HomeView()
        .environmentObject(cartViewModel)
)

// Access in any view
struct ProductDetailView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
}
```

## Offline First Design

### NetworkMonitor
```swift
class NetworkMonitor: ObservableObject {
    @Published var isConnected = true
    
    private let monitor = NWPathMonitor()
}
```

### Repository Implementation
```swift
func getProducts() async throws -> [Product] {
    if networkMonitor.isConnected {
        // Fetch from API
        let products = try await apiClient.get(...)
        // Cache for later
        try cache.save(products)
        return products
    } else {
        // Use cached data
        return cache.load()
    }
}
```

## Testing Strategy

### Unit Testing
```swift
func testProductRepository_fetchProducts_returnsCachedData() {
    // Mock dependencies
    let mockApiClient = MockAPIClient()
    let repository = ProductRepository(apiClient: mockApiClient)
    
    // Test offline scenario
    mockNetworkMonitor.isConnected = false
    let products = try await repository.getProducts()
    XCTAssertEqual(products.count, 2)
}
```

### ViewModel Testing
```swift
func testProductViewModel_fetchProducts_updatesState() {
    let mockRepository = MockProductRepository()
    let viewModel = ProductViewModel(repository: mockRepository)
    
    await viewModel.fetchProducts()
    
    XCTAssertEqual(viewModel.products.count, 5)
    XCTAssertFalse(viewModel.isLoading)
}
```

## Performance Considerations

### Memory
- Use `weak self` in closures
- Proper deinitialization
- Avoid retain cycles

### Network
- Request caching
- Connection pooling
- Timeout configuration
- Gzip compression

### UI
- LazyVGrid for efficient rendering
- AsyncImage with caching
- Debounced search
- Pagination support

## Security Measures

### API Communication
- HTTPS only
- Certificate pinning (recommended)
- Proper headers
- API key management

### Local Storage
- UserDefaults for non-sensitive data
- Keychain for credentials (recommended)
- No hardcoded secrets

### Input Validation
- Email format validation
- Password strength checks
- XSS prevention
- SQL injection prevention

## Scalability

### Adding New Features
1. Create new Models in `Data/Models/`
2. Create Repository in `Data/Repositories/`
3. Create ViewModel in `Presentation/ViewModels/`
4. Create Views in `Presentation/Views/`
5. Update AppCoordinator for navigation

### Code Reusability
- Use Protocol-Oriented Design
- Extract common patterns
- Build component library
- Share ViewModels across views

## References

- [Apple WWDC: Introducing SwiftUI](https://developer.apple.com/videos/play/wwdc2023/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [MVVM Pattern](https://www.objc.io/books/advanced-swift/)
- [Combine Framework](https://developer.apple.com/documentation/combine)
