// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class _flags<unsigned char> {
public:
    auto _and(_flags<unsigned char> const&, unsigned char);
    auto _and(unsigned char);
    auto _or(_flags<unsigned char> const&, unsigned char);
    auto _or(unsigned char);
    auto assign(_flags<unsigned char> const&);
    auto assign(unsigned char);
    auto get() const;
    auto invert();
    auto invert(_flags<unsigned char> const&);
    auto invert(unsigned char);
    auto zero();
};
