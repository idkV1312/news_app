import Foundation

struct Responce: Decodable, Hashable{
    let articles: [News]
}

struct News: Decodable, Hashable{
    let author: String?
    let title: String?
}
