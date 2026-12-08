// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class description {
public:
    description(shared_str const&);
    auto get_loophole(shared_str const&) const;
    auto load_actions(luabind::adl::object const&, std::__ndk1::vector<smart_cover::transitions::action*, xalloc<smart_cover::transitions::action*> >&);
    auto load_loopholes(shared_str const&);
    auto load_transitions(shared_str const&);
    auto process_loopholes();
    ~description();
};
} // namespace smart_cover
