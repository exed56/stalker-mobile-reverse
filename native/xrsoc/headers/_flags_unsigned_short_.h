// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class _flags<unsigned short> {
public:
    auto _and(_flags<unsigned short> const&, unsigned short);
    auto _and(unsigned short);
    auto _or(_flags<unsigned short> const&, unsigned short);
    auto _or(unsigned short);
    auto assign(_flags<unsigned short> const&);
    auto assign(unsigned short);
    auto get() const;
    auto invert();
    auto invert(_flags<unsigned short> const&);
    auto invert(unsigned short);
    auto zero();
};
