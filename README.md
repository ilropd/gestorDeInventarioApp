# Overview of GestorDeInventarioApp

GestorDeInventarioApp is an inventory management application built using SwiftUI. It allows users to view a list of products, edit their details, and display associated images. The app is designed with reactive data handling, asynchronous image loading with caching, and form validation to ensure correct user input. Navigation between screens is handled smoothly using SwiftUI’s NavigationView and toolbar system.

## App Entry Point
The application starts from a main struct, which defines the root of the user interface. The root view displays the product list. This setup ensures that when the app launches, users immediately see the inventory without additional steps. All subsequent views and data manipulations stem from this entry point.

## Product List View
The product list is displayed in a scrolling list, showing each product with its image, name, and price. Each row is selectable, allowing the user to navigate to an editing screen for that specific product. The list dynamically reflects the current state of the inventory, meaning that any changes in product data automatically update the list in real time.

## Data Model: Product
Each product in the inventory has a unique identifier, a name, a price, and an optional image URL. The app includes a preset collection of sample products for testing purposes. Some of these URLs are intentionally incorrect to demonstrate the app’s handling of image loading errors and placeholders. This data structure allows for both display and editing functionalities.

## View Model: ProductViewModel
The view model serves as the source of truth for the app’s product data. It maintains a list of all products and provides functions to load products asynchronously, update them when edited, and filter them based on search criteria. All changes are published to the UI, enabling reactive updates. This design ensures a clean separation between the user interface and the underlying data logic.

## Editing a Product
When a user selects a product from the list, they are taken to the edit screen. This view displays the product image, name, and price fields. Users can modify these fields and either save the changes or cancel. The save button is only enabled when the input is valid: the name cannot be empty and the price must be a valid number. Upon saving, the app updates the product in the view model, shows a confirmation alert, and triggers a subtle animation for visual feedback.

## Asynchronous Image Loading
Images are loaded asynchronously to prevent blocking the user interface. While an image is being fetched from the network, a loading indicator is shown. Once the image is successfully retrieved, it is displayed and cached for future use. If the URL is invalid or the download fails, a placeholder image with a red warning icon is displayed. This mechanism ensures a smooth user experience even with unreliable network data.

## User Interaction Flow
Users start by viewing the inventory list. They can scroll through products, tap any product to edit it, and see images load progressively. On the edit screen, users can modify the product’s name and price while the save button reacts to input validity. Canceling returns them to the list without changes, while saving updates the product data in the view model and reflects those changes in the main list immediately. Alerts inform users about successful updates or input errors.

## Key Features
- Dynamic product list with reactive updates.
- Editing functionality with form validation for product name and price.
- Asynchronous image loading with caching and error placeholders.
- Smooth navigation with toolbar-based cancel and save buttons.
- Visual feedback through animations and alerts.
- Sample data with intentional errors to test edge cases.

## Summary
GestorDeInventarioApp is a reactive inventory management app built in SwiftUI. It effectively separates data handling from the user interface, provides asynchronous and cached image loading, validates user input, and offers a polished navigation experience. The app demonstrates how modern SwiftUI and Combine patterns can create a responsive, user-friendly inventory management system.
