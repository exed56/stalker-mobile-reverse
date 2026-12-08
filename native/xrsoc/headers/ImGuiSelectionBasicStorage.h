// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ImGuiSelectionBasicStorage {
public:
    auto ApplyRequests(ImGuiMultiSelectIO*);
    auto Clear();
    auto Contains(unsigned int) const;
    auto GetNextSelectedItem(void**, unsigned int*);
    ImGuiSelectionBasicStorage();
    auto SetItemSelected(unsigned int, bool);
    auto Swap(ImGuiSelectionBasicStorage&);
};
