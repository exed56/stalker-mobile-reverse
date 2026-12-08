// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class BotNav {
public:
    auto build(std::__ndk1::vector<_vector3<float>, xalloc<_vector3<float> > > const&, char const*);
    auto cell_key(float, float);
    auto clear();
    auto flood(std::__ndk1::vector<_vector3<float>, xalloc<_vector3<float> > > const&);
    auto index_grid();
    auto load(char const*);
    auto nearest(_vector3<float> const&, bool) const;
    auto neighbours(unsigned int, std::__ndk1::vector<unsigned int, xalloc<unsigned int> >&) const;
    auto path(unsigned int, unsigned int, std::__ndk1::vector<unsigned int, xalloc<unsigned int> >&, std::__ndk1::vector<unsigned long, xalloc<unsigned long> > const*) const;
    auto save(char const*) const;
    auto walkable_line(_vector3<float> const&, _vector3<float> const&) const;
};
