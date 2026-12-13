public nonisolated extension Set {
    /// Inserts the element if absent, removes it if present.
    ///
    /// Useful for multi-select state in collection views where tapping
    /// a row should toggle its selection.
    ///
    /// - Parameter element: The element to insert or remove.
    mutating func toggleMembership(_ element: Element) {
        if contains(element) {
            remove(element)
        } else {
            insert(element)
        }
    }
}
