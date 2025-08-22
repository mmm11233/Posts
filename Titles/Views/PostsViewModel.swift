import Combine
import Foundation

import Combine

class PostsViewModel: ObservableObject {
    @Published private(set) var posts: [Post] = []
    private var cancellables = Set<AnyCancellable>()
    
    private let repository: PostsRepository
    
    init(repository: PostsRepository) {
        self.repository = repository
    }
    
    func loadPosts() {
        repository.fetchPosts()
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        print("Error fetching posts: \(error)")
                    }
                },
                receiveValue: { [weak self] posts in
                    self?.posts = posts
                }
            )
            .store(in: &cancellables)
    }
}
