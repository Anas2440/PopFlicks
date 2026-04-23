# 🎬 PopFlicks

PopFlicks is an iOS movie discovery application built using **Swift (UIKit)** and **TMDB API**.  
It demonstrates MVVM architecture, async networking, pagination, and local persistence using SwiftData.

---

## 📱 Features

### 🏠 Home Screen
- Displays popular movies from TMDB API
- Infinite scrolling pagination
- Shows poster, title, rating, and release year
- Loading and error states handled

---

### 🔍 Search Screen
- Search movies with debounced API calls (300ms)
- Paginated search results
- Empty state handling

---

### 🎬 Detail Screen
- Movie details: poster, overview, rating, runtime, genres
- Cast list with images
- Similar movies (horizontal scroll)
- Add / Remove from Watchlist

---

### 🔖 Watchlist
- Persistent local storage using SwiftData
- Add/remove movies
- Data survives app restart

---

## ⚙️ Tech Stack

- Swift 5
- UIKit (Storyboard)
- MVVM Architecture
- URLSession (async/await)
- SwiftData (persistence)
- NSCache image caching
- XCTest (basic unit tests)

---

## 🧠 Architecture

- **Presentation Layer:** ViewControllers + ViewModels  
- **Data Layer:** APIClient + DTOs  
- **Persistence:** SwiftData  
- **Core:** Image caching, helpers  

---

## 🌐 API Used

TMDB API:
- Popular Movies
- Search Movies
- Movie Details
- Credits
- Similar Movies

---

## 🚀 Key Highlights

- Clean MVVM separation
- Async/await networking
- Pagination implementation
- Debounced search
- Watchlist persistence
- Proper loading & error states
- Weak self usage to avoid retain cycles

---

## 🧪 Testing

- ViewModel unit test (state update validation)
- Watchlist logic test (add/remove behavior)

---

## 📦 Setup

1. Clone repo
2. Open in Xcode
3. Add TMDB API key in APIClient
4. Run on simulator (iOS 16+)

---

## 📌 Future Improvements

- Offline caching
- Skeleton loading UI
- Deep linking to detail screen
- Improved test coverage
- SwiftUI migration

---

## 👨‍💻 Author

Built as an iOS engineering assignment demonstrating real-world app architecture and API integration skills.
