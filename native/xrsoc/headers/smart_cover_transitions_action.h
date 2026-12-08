// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
namespace transitions {
class action {
public:
    action(luabind::adl::object const&);
    auto animation() const;
    auto animation(MonsterSpace::EBodyState const&) const;
    auto applicable() const;
    auto load_animations(luabind::adl::object const&);
    ~action();
};
} // namespace transitions
} // namespace smart_cover
