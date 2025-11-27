PrintIT: Real-Time Mobile Print Management System

 Project Overview

PrintIT is a comprehensive mobile application built with Flutter and Firebase designed to streamline the digital printing order process. It serves two distinct user types—Customers and Shopkeepers (Admins)—providing a seamless, real-time experience from file submission to order fulfillment.

The app's core strength is its real-time data flow, ensuring customers receive instant status and payment notifications while administrators manage the order queue without delay.

Key Highlights

Platform: iOS & Android (Cross-Platform Mobile).

Real-time Synchronization: Utilizes Firestore listeners for instant updates on order status and payment.

Role-Based Access: Secure dashboards segmented for Customer and Admin functionalities.

File Uploads: Integration with Firebase Storage (implied) for secure handling of customer files.

 Features

The application is split into two primary experiences tailored to the user's role.

1. Customer Features

Feature                             Description

Login/Signup             Secure authentication using Firebase Auth (Email/Password).

Customer Dashboard       Main view showing personalized order history and tracking.

File Upload              Allows customers to select and upload their print files and stores them in Firebase Storage.

Customization            Provides options for print configuration (e.g., paper type, number of copies, color mode).

Order Confirmation       Submits the complete print job details to the Firestore queue.

Payment Integration      Mocks or integrates with a payment gateway (e.g., Stripe/Razorpay) to update the payment status.

Real-Time Notifications  Uses Flutter streams (StreamBuilder) listening to Firestore changes to display instant alerts on order acceptance, denial, and payment confirmation.

2. Shopkeeper (Admin) Features

Feature                                Description

Admin Dashboard         Centralized, real-time view of all incoming orders, sorted by status and submission date.

Order Details           Ability to click on any order to view complete file and customization details.

Status Management       Dedicated controls to update the order fulfillment status in real-time: Pending → Accepted/Denied → Printing → Ready.

Payment Status Update   Manual or automated confirmation of payment status (Pending → Paid).

Real-Time Synchronization  Changes made by the Admin are instantly reflected on the corresponding Customer's device.

 Architecture

The PrintIT app follows a standard Flutter/Dart and Firebase architectural pattern.

Technology Breakdown

Flutter (UI/State Management): Utilizes widgets and a state management solution (e.g., Provider, Riverpod, or Bloc) to manage the complex application state, including authentication status and order lists.

Firebase Authentication: Handles user creation and session management, establishing the uid crucial for role verification.

Cloud Firestore: The primary database for storing all order metadata. Orders are stored in a public collection for easy real-time querying.

Firebase Storage: Used for storing the large print files uploaded by customers. The Firestore document only holds a secure reference (URL) to this file.

Setup and Installation

Prerequisites

Flutter SDK: Installed and configured.

Firebase Project: A new project configured in the Firebase Console.

Firebase CLI: Installed for deployment.

FlutterFire CLI: For connecting the Flutter app to the Firebase project.

1. Project Initialization

Clone the repository:

git clone https://github.com/mairahzafar/PRINTIT_Project
cd PrintIT


Install dependencies:

flutter pub get


Connect to Firebase using the FlutterFire CLI:

flutterfire configure


(This step generates the platform-specific config files like firebase_options.dart)

2. Configure Firebase Services

Ensure the following services are enabled in your Firebase Console:

Authentication: Enable Email/Password sign-in method.

Cloud Firestore: Start in production mode.

Firebase Storage: Ensure the default bucket is created.

3. Deploy Security Rules (CRITICAL)

To enforce the role-based access control, the following Firestore Security Rules must be deployed.

rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Check if the authenticated user's UID exists in the 'admins' collection
    function isAdmin() {
      // NOTE: Replace {appId} with your actual appId if hardcoding, 
      // but in the Canvas environment, use the provided variables.
      return get(/databases/$(database)/documents/artifacts/$(appId)/admins/$(request.auth.uid)).exists();
    }

    // --- 1. Admin/Shopkeeper List ---
    match /artifacts/{appId}/admins/{userId} {
        allow read: if request.auth != null; 
        allow write: if false; 
    }

    // --- 2. Public Orders Collection (The Central Queue) ---
    match /artifacts/{appId}/public/data/orders/{orderId} {
      
      // CREATE: Any authenticated user (customer) can create an order.
      allow create: if request.auth != null; 
      
      // READ: 
      // Admins can read all orders.
      // Customers can only read orders where customerId matches their UID.
      allow read: if isAdmin() || (resource.data.customerId == request.auth.uid);
      
      // UPDATE: Only Admins can update orders (status, payment).
      allow update: if isAdmin();
      
      // DELETE: Disable deletion from the app.
      allow delete: if false;
    }
    
    // --- 3. Default Rule ---
    match /{document=**} {
      allow read, write: if false;
    }
  }
}


4. Running the App

Connect a mobile device or start an emulator.

Run the application:

flutter run
