import Foundation
import Combine

protocol PostsRepository {
    func fetchPosts() -> AnyPublisher<[Post], Error>
}


class RemotePostsRepository: PostsRepository {
    func fetchPosts() -> AnyPublisher<[Post], Error> {
        let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
        
        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: [Post].self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
}
