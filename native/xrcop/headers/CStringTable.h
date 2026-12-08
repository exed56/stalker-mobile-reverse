// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStringTable {
public:
    auto Destroy();
    auto FillLanguageToken();
    auto GetCurrency() const;
    auto GetCurrentFontPrefix() const;
    auto GetCurrentLanguage() const;
    auto GetLanguagesToken() const;
    auto Init();
    auto Load(char const*, char const*, bool);
    auto ParseLine(char const*);
    auto ReloadLanguage();
    auto SetLanguage();
    auto find_id(shared_str const&) const;
    auto has_translation(shared_str const&) const;
    auto rescan();
    auto snapshot() const;
    auto translate(shared_str const&) const;
    auto translate(shared_str const&, shared_str const&) const;
    auto translate(shared_str const&, shared_str&) const;
};
