//
//  FeedView.swift
//  SocialMediaFeed
//
import SwiftUI

struct FeedView: View {
    @StateObject var viewModel = FeedViewModel()

    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.postVMs) { postVM in
                    PostCellView(viewModel: postVM)
                        .listRowInsets(EdgeInsets())
                }

                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
            .listStyle(PlainListStyle())
            .refreshable {
                viewModel.refresh()
            }
            .navigationTitle("Social Feed")
            .onAppear {
                viewModel.loadInitialPosts()
            }
        }
    }
}
