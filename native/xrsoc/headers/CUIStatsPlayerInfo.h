// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIStatsPlayerInfo {
public:
    auto AddField(float, CGameFont*, unsigned int, bool);
    CUIStatsPlayerInfo(std::__ndk1::vector<PI_FIELD_INFO, xalloc<PI_FIELD_INFO> >*, CGameFont*, unsigned int);
    auto GetInfoByID(char const*);
    auto InitPlayerInfo(_vector2<float>, _vector2<float>);
    auto SetInfo(game_PlayerState*);
    auto Update();
    ~CUIStatsPlayerInfo();
};
