// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CHARACTER_COMMUNITY {
public:
    CHARACTER_COMMUNITY();
    auto DeleteIdToIndexData();
    auto InitIdToIndex();
    auto ResetRelations();
    auto id() const;
    auto relation(int);
    auto relation(int, int);
    auto set(shared_str, bool);
    auto set_relation(int, int, int);
    auto sympathy(int);
    auto team() const;
    ~CHARACTER_COMMUNITY();
};
