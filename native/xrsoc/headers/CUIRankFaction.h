// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIRankFaction {
public:
    CUIRankFaction();
    CUIRankFaction(shared_str const&);
    auto get_faction_power() const;
    auto init_from_xml(CUIXml&);
    auto rating(unsigned char, bool);
    auto update_info(unsigned char);
};
