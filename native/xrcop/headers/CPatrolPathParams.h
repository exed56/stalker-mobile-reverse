// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPatrolPathParams {
public:
    CPatrolPathParams(char const*, EPatrolStartType, EPatrolRouteType, bool, unsigned int);
    auto count() const;
    auto flag(unsigned int, unsigned char) const;
    auto flags(unsigned int) const;
    auto game_vertex_id(unsigned int) const;
    auto level_vertex_id(unsigned int) const;
    auto name(unsigned int) const;
    auto point(_vector3<float> const&) const;
    auto point(char const*) const;
    auto point(unsigned int) const;
    auto script_register(lua_State*);
    auto terminal(unsigned int) const;
    ~CPatrolPathParams();
};
