// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMapLocation {
public:
    CMapLocation(char const*, unsigned short);
    auto CalcDirection();
    auto CalcLevelName();
    auto CalcPosition();
    auto Collidable() const;
    auto DisablePointer();
    auto DisableSpot();
    auto EnablePointer();
    auto EnableSpot();
    auto GetHint() const;
    auto GetLastPosition() const;
    auto GetPosition() const;
    auto GetSpotBorder(CMapSpot*);
    auto GetSpotPointer(CMapSpot*);
    auto HighlightSpot(bool, Fcolor const&);
    auto HintEnabled() const;
    auto InitUserSpot(shared_str const&, _vector3<float> const&);
    auto IsUserDefined() const;
    auto LoadSpot(char const*);
    auto ObjectID();
    auto PointerEnabled() const;
    auto SetHint(shared_str const&);
    auto SetUserDefinedFlag(int);
    auto SpotEnabled() const;
    auto SpotSize();
    auto Update();
    auto UpdateLevelMap(CUICustomMap*);
    auto UpdateMiniMap(CUICustomMap*);
    auto UpdateSpot(CUICustomMap*, CMapSpot*);
    auto UpdateSpotPointer(CUICustomMap*, CMapSpotPointer*);
    auto UpdateTTL();
    auto destroy();
    auto load(IReader&);
    auto save(IWriter&);
    auto script_register(lua_State*);
};
