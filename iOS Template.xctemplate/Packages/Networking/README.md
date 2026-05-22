
# Networking

A modular, testable, and concurrent-ready networking layer in Swift. Powered by Alamofire.

### **Overview**

Networking is a lightweight, yet powerful, networking abstraction built atop Alamofire. It's designed to provide developers a simple way to interact with APIs while also providing advanced features like custom error handling, interceptors, and support for new Swift concurrency.

## Table of Contents
1. [Features](#features)
2. [Installation](#installation)
3. [Usage](#usage)
    - [Defining API Requests](#defining-api-requests)
    - [Repository Pattern](#repository-pattern)
    - [Networking Service](#networking-service)
    - [Use Cases](#use-cases)
    - [Executing Requests](#executing-requests)

## Features
- **API Request & URLRequest Conversion**
- **Repository Pattern**
- **Alamofire Integration**
- **Authentication Interceptor**
- **BackendError & APIErrorHandler**
- **Use Case Abstraction**
- **AuthenticationService**
- **Async/Await & Callback Support**

## Installation

Download it and add to project as locale package.

## Usage

### Defining API Requests
Each request to the API can be encapsulated in a struct that conforms to the `APIRequest` protocol.

```swift
struct GetUserRequest: APIRequest {
    var method: HTTPMethod { return .get }
    let userId: Int
    var path: String { return "users/\(userId)" }
    //... other properties and methods
}
```

This makes it straightforward to build, modify, and execute requests.

### Repository Pattern
Using the Repository pattern, you can abstract away the source of your data. Here's how to use the `UserRepository`:

```swift
protocol UserRepository {
    func getUser(by id: Int) async throws -> User
}

class UserRepositoryImpl: UserRepository {
    func getUser(by id: Int) async throws -> User {
        let request = GetUserRequest(userId: id)
        return try await networkService.execute(request: request)
    }
}
```

### Networking Service

The `AlamofireNetworkService` handles the actual execution of your requests. It uses Alamofire under the hood:

```swift
class AlamofireNetworkService: NetworkService { 
    func execute<T: Decodable>(request: APIRequest) async throws -> T {
        let urlRequest = try request.asUrlRequest()
        //... handle response and errors
    }
}
```

### Use Cases

Use Cases encapsulate specific business logic operations. For example, fetching a user:

```swift
class GetUserUseCase {
    private let userRepository: UserRepository
    
    init(userRepository: UserRepository) {
        self.userRepository = userRepository
    }
    
    func execute(with id: Int) async throws -> User {
        try await userRepository.getUser(by: id)
    }
}
```

### Executing Requests

With everything set up, executing requests becomes simple. Here's how you can do it using both async/await and callbacks:

Using async/await:

```swift
let useCase = GetUserUseCase(userRepository: UserRepositoryImpl())
let user = try await useCase.execute(with: userID)
```

Using the callback pattern:

```swift
useCase.execute(with: userID) { result in 
    switch result {
    case .success(let user):
        print(user.name)
    case .failure(let error):
        print(error.localizedDescription)
    }
}
```

#### **Handling Custom Errors**

SwiftNetworkKit supports custom error handling. Define custom error translations and handle backend-specific errors with ease.

```swift
let error = CustomError(responseCode: 450)
print(error.description) // Outputs: "Custom backend error occurred."
```

### **Additional Notes**

- Always ensure your models conform to `Decodable` when expecting JSON responses.
- Make sure to extend `CustomError` for more backend-specific error codes if necessary.
- You can expand the library by adding more interceptors for specific use cases.
