import Foundation

class GroceryViewModel: ObservableObject {

    @Published var items: [GroceryItem] = []

    func addItem(name: String) {

        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedName.isEmpty else {
            return
        }

        items.append(GroceryItem(name: trimmedName))
    }

    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    func deleteItem(_ item: GroceryItem) {

        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items.remove(at: index)
        }
    }
}
