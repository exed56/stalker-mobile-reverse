// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace XRay {
namespace Media {
class Image {
public:
    Image(unsigned int, unsigned int, void*, XRay::Media::ImageDataFormat);
    auto OpenJPEG(IReader const&);
    auto OpenJPEG(unsigned char const*, unsigned int);
    auto SaveJPEG(IWriter&, int, bool);
    auto SaveTGA(IWriter&, XRay::Media::ImageDataFormat, bool);
    auto SaveTGA(IWriter&, bool);
    auto SaveTGA(char const*, XRay::Media::ImageDataFormat, bool);
    auto SaveTGA(char const*, bool);
    ~Image();
};
} // namespace Media
} // namespace XRay
