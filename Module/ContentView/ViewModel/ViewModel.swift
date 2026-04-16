import SwiftUI


extension ContentView{
    @Observable
    class ViewModel {
        private let networkManager = NetworkManager()
        var searchText: String = ""
        private(set) var news: [News] = []
        
        func sendRequest(){
            networkManager.sendRequest(q: searchText){
                result in switch result {
                case .success(let news):
                    self.news = news
                case .failure(let error):
                    print(error)
                }
            }
        }
    }
}

