// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundRender_Source {
public:
    auto LoadWave(char const*);
    auto close_ovf(OggVorbis_File*&);
    auto decompress(void*, unsigned int, unsigned int, OggVorbis_File*) const;
    auto i_decompress(OggVorbis_File*, char*, unsigned int) const;
    auto i_decompress(OggVorbis_File*, float*, unsigned int) const;
    auto load(char const*);
    auto open() const;
    auto unload();
    ~CSoundRender_Source();
};
