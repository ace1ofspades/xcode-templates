import XCTest
@testable import Networking

// MARK: - Mocks

struct MockAPIRequest: RequestProviding {
    var method: String { return "GET" }
    var path: String { return "mock" }
    var urlParameters: [String: String]? { return ["param": "value"] }
    var bodyParameters: [String : Any]? { return nil }
    var baseURL: URL { return URL(string: "baseURL/")! }
}

class MockNetworkService: NetworkService {
    
    func execute<T: Decodable>(request: RequestProviding) async throws -> T {
        return User.Response(id: 5, name: "Eren Bayrak") as! T
    }
    
    func execute<T>(request: RequestProviding, completion: @escaping (Result<T, Error>) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            completion(.success(User.Response(id: 5, name: "Eren Bayrak") as! T))
        }
    }
    
}

class NetworkingTests: XCTestCase {

    // MARK: - Properties

    var mockNetworkService: MockNetworkService!
    
    // MARK: - Setup & Teardown
    
    override func setUpWithError() throws {
        mockNetworkService = MockNetworkService()
    }

    override func tearDownWithError() throws {
        mockNetworkService = nil
    }
    
    // MARK: - Test Cases

    func testAPIRequestUrlParameters() throws {
        let mockRequest = MockAPIRequest()
        let urlRequest = try mockRequest.asUrlRequest()
        XCTAssertEqual(urlRequest.url?.absoluteString, "baseURL/mock?param=value")
    }
    
    func testNetworkServiceExecute() async throws {
        let repository = UserRepositoryImpl(networkService: mockNetworkService)
        let useCase = GetUserUseCase(userRepository: repository)
        let request = User.Request(id: 5)
        let response = try await useCase.execute(with: request)
        XCTAssertEqual(response.name, "Eren Bayrak")
    }

}



