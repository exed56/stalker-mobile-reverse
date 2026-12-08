// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class xrTime {
public:
    auto add(xrTime const&);
    auto dateToString(int) const;
    auto diffSec(xrTime const&) const;
    auto get(unsigned int&, unsigned int&, unsigned int&, unsigned int&, unsigned int&, unsigned int&, unsigned int&) const;
    auto set(int, int, int, int, int, int, int);
    auto setHMS(int, int, int);
    auto setHMSms(int, int, int, int);
    auto sub(xrTime const&);
    auto timeToString(int) const;
};
