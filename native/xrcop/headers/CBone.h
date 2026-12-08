// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CBone {
public:
    CBone();
    auto CopyData(CBone*);
    auto LoadData(IReader&);
    auto Load_0(IReader&);
    auto Load_1(IReader&);
    auto ResetData();
    auto Save(IWriter&);
    auto SaveData(IWriter&);
    auto get_obb() const;
};
