import SwiftUI

struct ContentView: View {
    @State var vm = ViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color.blue.opacity(0.15), Color.white],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                if vm.news.isEmpty {
                    EmptyStateView()
                } else {
                    List {
                        ForEach(vm.news, id: \.self) { item in
                            NewsCard(item: item)
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .searchable(text: $vm.searchText, prompt: "Search news...")
            .navigationTitle("News")
            .onSubmit(of: .search) {
                vm.sendRequest()
            }
        }
    }
}


struct NewsCard: View {
    let item: News
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.blue.opacity(0.15))
                    .frame(width: 50, height: 50)
                
                Image(systemName: "newspaper.fill")
                    .foregroundColor(.blue)
                    .font(.title3)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                
                Text(item.title ?? "No title")
                    .font(.headline)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                
                HStack(spacing: 4) {
                    Image(systemName: "person.fill")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Text(item.author ?? "Unknown author")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                HStack {
                    Spacer()
                    Label("Read", systemImage: "arrow.right")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.08), radius: 5, x: 0, y: 3)
        )
        .padding(.vertical, 6)
    }
}

struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 40))
                .foregroundColor(.gray.opacity(0.6))
            
            Text("Search for news")
                .font(.headline)
            
            Text("Type something in the search bar above")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .multilineTextAlignment(.center)
        .padding()
    }
}

#Preview {
    ContentView()
}
