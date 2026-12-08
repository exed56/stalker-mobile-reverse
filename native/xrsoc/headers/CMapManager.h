// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMapManager {
public:
    auto AddMapLocation(shared_str const&, unsigned short);
    auto AddRelationLocation(CInventoryOwner*);
    auto AddUserLocation(shared_str const&, shared_str const&, _vector3<float> const&, char const*);
    CMapManager();
    auto Destroy(CMapLocation*);
    auto DisableAllPointers();
    auto GetMapLocation(shared_str const&, unsigned short);
    auto GetMapLocations(shared_str const&, unsigned short, std::__ndk1::vector<CMapLocation*, xalloc<CMapLocation*> >&);
    auto GetMapLocationsForObject(unsigned short, std::__ndk1::vector<CMapLocation*, xalloc<CMapLocation*> >&);
    auto HasMapLocation(shared_str const&, unsigned short);
    auto Locations();
    auto OnObjectDestroyNotify(unsigned short);
    auto OnUIReset();
    auto RemoveMapLocation(CMapLocation*);
    auto RemoveMapLocation(shared_str const&, unsigned short);
    auto RemoveMapLocationByObjectID(unsigned short);
    auto Update();
    auto script_register(lua_State*);
    ~CMapManager();
};
