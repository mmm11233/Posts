import UIKit

class PostCell: UITableViewCell {
    static let identifier = "PostCell"
    
    func configure(with post: Post) {
        textLabel?.text = post.title
    }
}
