// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IReaderBase<IReader> {
public:
    auto IReaderBase();
    auto eof() const;
    auto impl();
    auto r(void*, unsigned long);
    auto r_angle16();
    auto r_angle8();
    auto r_chunk(unsigned int, void*);
    auto r_chunk_safe(unsigned int, void*, unsigned long);
    auto r_dir(_vector3<float>&);
    auto r_fcolor(Fcolor&);
    auto r_float();
    auto r_float_q16(float, float);
    auto r_float_q8(float, float);
    auto r_fvector2(_vector2<float>&);
    auto r_fvector3(_vector3<float>&);
    auto r_fvector4(_vector4<float>&);
    auto r_ivector4(_vector2<int>&);
    auto r_ivector4(_vector3<int>&);
    auto r_ivector4(_vector4<int>&);
    auto r_s16();
    auto r_s32();
    auto r_s64();
    auto r_s8();
    auto r_sdir(_vector3<float>&);
    auto r_u16();
    auto r_u32();
    auto r_u64();
    auto r_u8();
    auto r_vec3();
    auto r_vec4();
    auto rewind();
};
