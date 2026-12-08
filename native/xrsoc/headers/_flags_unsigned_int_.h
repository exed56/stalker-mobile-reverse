// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class _flags<unsigned int> {
public:
    auto _and(_flags<unsigned int> const&, unsigned int);
    auto _and(unsigned int);
    auto _or(_flags<unsigned int> const&, unsigned int);
    auto _or(unsigned int);
    auto assign(_flags<unsigned int> const&);
    auto assign(unsigned int);
    auto get() const;
    auto invert();
    auto invert(_flags<unsigned int> const&);
    auto invert(unsigned int);
    auto one();
    auto zero();
};
