# Design & UI Guide: UniDrive JOD

## 1. Visual Identity (Branding)
*   **Primary Color:** `#1E3A8A` (Royal Blue) - Represents trust, depth, and the automotive industry.
*   **Secondary Color:** `#64748B` (Slate Gray) - Used for descriptions, labels, and icons.
*   **Accent Color:** `#F59E0B` (Amber) - Used for "EV Battery," "Ratings," and "Urgent Notifications."
*   **Background:** `#F8FAFC` (Off-white) - Clean background to make car images pop.
*   **Typography:** 
    *   **Headlines:** Inter Bold (Size 24).
    *   **Body:** Inter Medium (Size 14).
    *   **Price:** Roboto Mono (Size 18) - Gives a technical/digital look to JOD prices.

## 2. UI Components Style
*   **Cards:** 12px border radius, `0.05` opacity black shadow, white background.
*   **Buttons:** Height 55px, `BorderRadius.circular(12)`.
*   **Input Fields:** Filled with `#F1F5F9`, no borders, 12px radius, focused border in Royal Blue.
*   **Icons:** Linear style icons (e.g., Lucide or HeroIcons).
*   **Car Images:** Use `BoxFit.cover` with a subtle gradient overlay on the bottom.

## 3. Screen-by-Screen UI Requirements

### A. Auth Screens
*   **Login:** Minimalist. Large Royal Blue car icon at the top. Two inputs and a primary blue button.
*   **Register:** Multi-step form or long scroll. Include "Upload License" buttons with "Success" checkmarks once Firebase Storage upload is complete.

### B. Home & Search
*   **Top Bar:** User's location and Profile picture.
*   **Categories:** Horizontal scrolling list of car types with small icons (SUV, Sedan, etc.).
*   **Car Card:** Large image, Title (Brand + Model), horizontal row for Specs (Manual, 5 Seats, Petrol), and a JOD/Day price tag in the bottom right.

### C. Car Details
*   **Header:** Image carousel with indicator dots.
*   **Spec Grid:** 2x2 grid showing Engine CC, Transmission, Fuel Type, and Seats.
*   **Sticky Footer:** "Book Now" button with the price clearly visible next to it.

### D. Booking & Payment
*   **Calendar:** Royal Blue selection range.
*   **Summary:** "Receipt" style card showing:
    *   Rent: [Amount] JOD
    *   Tax (16%): [Amount] JOD
    *   Total: [Amount] JOD

### E. Admin Dashboard
*   **Stats Row:** Three small cards (Revenue, Active Trips, Pending Approvals).
*   **User Approval Card:** Show the uploaded ID photo with "Approve" (Green) and "Reject" (Red) buttons.

## 4. Development Phases

### Phase 1: The Foundation (Firebase & Auth)
*   Setup Firebase Project.
*   Build Login/Signup screens.
*   Implement ID Upload to Firebase Storage.
*   Create the "Role Check" logic to identify Admin users.

### Phase 2: Fleet Discovery
*   Create Firestore `cars` collection.
*   Build Home Screen and Search Filters.
*   Implement Car Detail page with image fetching from Storage.

### Phase 3: The Transaction
*   Build Date/Time selection logic.
*   Implement Booking Firestore document creation.
*   Build the Mock Payment and E-Signature UI.

### Phase 4: Active Operations
*   Build the "My Trips" dashboard.
*   Implement Camera integration for Pre/Post trip photos.
*   Real-time trip countdown timer.

### Phase 5: Management & Maintenance
*   Build the Admin screens (Manage Cars, Approve Users).
*   Implement Rating and Review logic.
*   Final UI Polish and Bug fixing.

---

## 5. AI Coding Prompt Example
*Use this to generate screens:*
> "Create a Flutter screen for 'Car Details' using Material 3. Primary color is #1E3A8A. Background is #F8FAFC. Include an image carousel at the top, a 2x2 spec grid (Seats, Transmission, Fuel, CC), and a sticky bottom navigation bar with a 'Book Now' button and JOD price. Fetch data from a Firestore document."