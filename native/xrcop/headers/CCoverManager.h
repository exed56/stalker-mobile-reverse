// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCoverManager {
public:
    CCoverManager();
    auto actualize_smart_covers() const;
    auto add_smart_cover(char const*, smart_cover::object const&, bool const&, bool const&, luabind::adl::object const&) const;
    auto clear();
    auto clear_covers(std::__ndk1::vector<CCoverPoint*, xalloc<CCoverPoint*> >&);
    auto compute_static_cover();
    auto remove_nearby_covers(smart_cover::cover const&, smart_cover::object const&) const;
    auto smart_cover(shared_str const&) const;
    ~CCoverManager();
};
