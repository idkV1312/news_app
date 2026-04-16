import Foundation

enum ErrorsList: Error{
    case invalidURL, nullData, decodableError

}

class NetworkManager{
    //    https://newsapi.org/v2/everything?q=tesla&from=2026-03-15&sortBy=publishedAt&apiKey=a16c413d8b854273b5595f9cf9d56620
    
    func sendRequest(q: String, complition: @escaping (Result<[News], Error>) -> Void){
        var urlComponents = URLComponents(string: "https://newsapi.org/v2/everything")
        urlComponents?.queryItems = [
            URLQueryItem(name: "apiKey", value: "a16c413d8b854273b5595f9cf9d56620"),
            URLQueryItem(name: "q", value: q),
            URLQueryItem(name: "pageSize", value: "20"),
            URLQueryItem(name: "language", value: "ru")
        ]
        
        guard let url = urlComponents?.url else {
            complition(.failure(ErrorsList.invalidURL))
            return
        }
        
        let request = URLRequest(url: url)
        
        URLSession.shared.dataTask(with: request) {
            data, _, error in
            guard error == nil else{
                complition(.failure(error!))
                return
            }
            
            guard let data else{
                complition(.failure(ErrorsList.nullData))
                return
            }
            
            if let responce = try? JSONDecoder().decode(Responce.self, from: data){
                complition(.success(responce.articles))
            } else {
                complition(.failure(ErrorsList.decodableError))
            }
            }.resume()
    }
}
