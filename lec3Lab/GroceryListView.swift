import SwiftUI
import SwiftData

struct GroceryListView: View {

    @Environment(\.modelContext) private var context

    @Query private var items: [GroceryItem]

    @State private var itemName = ""

    @State private var showDeleteAlert = false
    @State private var selectedItem: GroceryItem?

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        VStack {

            Text("Shopping List")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top)

            HStack {

                TextField("Enter grocery item", text: $itemName)
                    .textFieldStyle(.roundedBorder)

                Button("Add") {

                    let trimmedName = itemName.trimmingCharacters(in: .whitespacesAndNewlines)

                    guard !trimmedName.isEmpty else { return }

                    let item = GroceryItem(name: trimmedName)

                    context.insert(item)

                    itemName = ""
                }
            }
            .padding()

            ScrollView {

                LazyVGrid(columns: columns, spacing: 16) {

                    ForEach(items) { item in

                        VStack(spacing: 12) {

                            Image(systemName: "cart.fill")
                                .font(.largeTitle)

                            Text(item.name)
                                .font(.headline)

                            Button(role: .destructive) {

                                selectedItem = item
                                showDeleteAlert = true

                            } label: {

                                Label("Delete",
                                      systemImage: "trash")
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.gray.opacity(0.2))
                        .cornerRadius(12)
                    }
                }
                .padding()
            }
        }
        .alert("Delete Item", isPresented: $showDeleteAlert) {

            Button("Delete", role: .destructive) {

                if let item = selectedItem {
                    context.delete(item)
                }

                selectedItem = nil
            }

            Button("Cancel", role: .cancel) {
                selectedItem = nil
            }

        } message: {

            Text("Are you sure you want to delete this item?")
        }
    }
}

#Preview {
    GroceryListView()
        .modelContainer(for: GroceryItem.self)
}
