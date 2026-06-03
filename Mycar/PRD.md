# Product Requirements Document (PRD): UniDrive JOD
**Project:** University Car Rental System  
**Tech Stack:** Flutter & Firebase  
**Currency:** JOD (Jordanian Dinar)

---

## 1. User Roles & Access Control
1. The system shall support two roles: `User` and `Admin`.
2. Role data shall be stored in the Firestore `users` collection under the `role` field.
3. The Admin Panel shall be hidden from the UI unless `user.role == 'admin'`.
4. Unauthorized users attempting to access admin routes shall be redirected to the Home screen.

## 2. Authentication & Profile (Firebase Auth)
5. User registration via Email and Password.
6. User login with error handling (e.g., "User not found").
7. Password reset functionality via Firebase Auth.
8. Persistent login state using Firebase `authStateChanges`.
9. Firestore user document creation upon signup (UID, Name, Email, Phone, Role).
10. Mandatory Driver’s License upload (Front) to Firebase Storage.
11. Mandatory Driver’s License upload (Back) to Firebase Storage.
12. Profile status field: `isVerified` (Boolean, default: false).
13. Phone number validation for Jordan (+962).
14. Ability to update profile picture in Firebase Storage.
15. Ability to edit display name and contact phone.
16. "Delete Account" functionality (clears Auth and Firestore data).
17. Logout functionality.
18. Password visibility toggle in text fields.
19. Real-time profile updates using Firestore snapshots.

## 3. Car Inventory & Specs (Firestore)
20. Car collection in Firestore containing: Brand, Model, Year.
21. Field for Transmission (Automatic/Manual).
22. Field for Fuel Type (Petrol, Hybrid, Electric).
23. **EV Feature:** Current battery charge percentage field.
24. Field for Number of Seats.
25. Field for Luggage Capacity (Number of bags).
26. Field for Engine Size (CC).
27. Field for Safety Features (Airbags, ABS).
28. Field for Comfort Features (AC, Bluetooth, Sunroof).
29. Price per Day field in JOD.
30. `imageUrls` array field (linked to Firebase Storage).
31. `isAvailable` boolean flag for real-time status.
32. `isInMaintenance` boolean flag.
33. Car description (Long text).
34. Average Rating field (Double).

## 4. Search & Discovery
35. Real-time search bar for brand and model names.
36. Filter cars by Category (SUV, Sedan, Hatchback, Luxury).
37. Filter by Price Range (JOD).
38. Filter by Fuel Type.
39. Filter by Transmission.
40. Sort by Price (Low to High).
41. Sort by Price (High to Low).
42. Sort by User Rating.
43. Map View integration (Google Maps SDK).
44. Map Markers showing car locations and JOD prices.
45. Automatic "Distance from me" calculation (KM).
46. "Recent Searches" saved locally.
47. "Clear All Filters" functionality.
48. Skeleton loaders while car data is fetching from Firebase.
49. Empty state UI when no cars match filters.

## 5. Booking Engine & Logic
50. Pick-up Date and Time selection.
51. Drop-off Date and Time selection.
52. Calculation of total rental days.
53. **Tax Calculation:** 16% Tax added to base price.
54. Total Price breakdown (Daily Rate * Days + Tax).
55. Validation: Block past dates for booking.
56. Validation: Block dates already reserved in Firestore for a specific car ID.
57. **Instant Booking:** Create a document in `bookings` collection immediately.
58. Unique 8-character Booking ID generation.
59. Link booking document to User UID and Car ID.
60. Push Notification for booking confirmation (FCM).
61. Booking status field: `status` (Pending, Active, Completed, Cancelled).
62. Digital Rental Agreement viewing.
63. **E-Signature:** Capture user signature and save as PNG in Firebase Storage.

## 6. Mock Payments
64. UI for Credit Card input (Card number, Expiry, CVV).
65. Visual validation for card brand (Visa/Mastercard).
66. "Processing Payment" simulation with a 2-second delay.
67. Successful transaction screen showing JOD amount.
68. Mock Security Deposit notice (e.g., 100 JOD held).
69. "Pay at Pickup" toggle option.
70. History of payments stored in a sub-collection for the user.

## 7. Trip Operations
71. "Start Trip" button becomes active only at the pickup time.
72. **Pre-Trip Inspection:** Upload 4 photos to Firebase Storage.
73. Damage Checklist (Select body parts with existing scratches).
74. Manual input for "Starting Mileage."
75. Fuel policy reminder (Full-to-Full).
76. In-app navigation link to car location via Google Maps.
77. Active Trip Timer showing remaining hours/days.
78. "Report Issue" button (Sends message to admin).
79. Trip Extension request (Updates Firestore if car is free).
80. **Post-Trip Inspection:** Upload 4 photos to Firebase Storage.
81. Manual input for "Ending Mileage."
82. Full-tank verification checkbox.
83. Automatic calculation of total distance driven.
84. Update Car status to `isAvailable: true` upon trip completion.

## 8. Ratings & Feedback
85. User rating (1-5 stars) for the car.
86. User text review for the experience.
87. User rating for car cleanliness.
88. Average car rating calculation logic.
89. Admin rating for user behavior (stored in user profile).
90. "Report User" flag for admin use.
91. Reviews visible on the car detail page.

## 9. Admin Panel (Hidden Role-Based)
92. Admin-only dashboard tab.
93. Total Revenue widget (Calculated from Firestore).
94. Active Rentals list view.
95. **Fleet Management:** Add new car (Uploads to Storage/Firestore).
96. **Fleet Management:** Edit existing car details.
97. **Fleet Management:** Delete car (Removes from Storage/Firestore).
98. **User Verification:** Approve/Reject Driver Licenses.
99. **User Management:** Blacklist user (sets `isBanned: true`).
100. View all damage reports and uploaded photos.
101. Maintenance Toggle (Hides car from user search).
102. Global Booking History view.
103. Real-time notifications for new bookings.
104. Analytics: Most rented car category.
105. Export simple booking log (UI Representation).