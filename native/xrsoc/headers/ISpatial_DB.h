// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ISpatial_DB {
public:
    ISpatial_DB(char const*);
    auto _insert(ISpatial_NODE*, _vector3<float>&, float);
    auto _node_create();
    auto _node_destroy(ISpatial_NODE*&);
    auto _remove(ISpatial_NODE*, ISpatial_NODE*);
    auto initialize(Fbox3 const&);
    auto insert(ISpatial*);
    auto q_box(std::__ndk1::vector<ISpatial*, xalloc<ISpatial*> >&, unsigned int, unsigned int, _vector3<float> const&, _vector3<float> const&);
    auto q_frustum(std::__ndk1::vector<ISpatial*, xalloc<ISpatial*> >&, unsigned int, unsigned int, CFrustum const&);
    auto q_ray(std::__ndk1::vector<ISpatial*, xalloc<ISpatial*> >&, unsigned int, unsigned int, _vector3<float> const&, _vector3<float> const&, float);
    auto q_sphere(std::__ndk1::vector<ISpatial*, xalloc<ISpatial*> >&, unsigned int, unsigned int, _vector3<float> const&, float);
    auto remove(ISpatial*);
    auto update(unsigned int);
    auto verify();
    ~ISpatial_DB();
};
