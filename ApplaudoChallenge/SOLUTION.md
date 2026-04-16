# Applaudo iOS Code Challenge by Sergio Acosta

---
## Technical Decitions

- For the architecture y focused on use mvvm because is the best way to use SwiftUI right know and is very comfortable and fast to do it.
- By continue having separated modules, the main app doesn't need to know how data is fetched or stored. We can update your database logic or networking engine without touching your UI code, making the system much more stable
- With the use of NetworkingRequesterType and DataServiceProtocol allows you to swap real services for Mocks. This makes Unit Testing and SwiftUI Previews very fast

---

## Assumptions

- By assuming that components (Models, Networking, and Storage) live in external modules, they need to be explicitly marked as public. We also assumed that you wanted to encapsulate the "internal" logic for safety while only exposing a clean interface to the Main App.

- I assumed that Testability was one priority. By creating protocols, I moved away from a "hardcoded" app, assuming that eventually we needed to write Unit Tests or use Mocks for Xcode Previews.

- I assumed that UI was one priority too. By creating protocols, I tried to create a good looking app for the final user, but creating a lot of complex reusable components to be able to build view in the future with more facility.
---

## Future Improvements & Next Steps

- I aim to implement a robust testing suite using XCTest. By leveraging the existing protocols, I would inject Mocks to verify business logic, network error handling, and the persistence layer, ensuring 100% reliability of the data flow.

- I plan to refine the 'Add Cat' flow to enhance overall performance. Ensuring the UI remains perfectly fluid.

- I would prepare the entire app for global markets by implementing String Catalogs. This involves moving all hardcoded strings into a localized architecture to support multiple languages and regional formats.

---
