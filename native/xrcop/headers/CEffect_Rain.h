// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEffect_Rain {
public:
    auto Born(CEffect_Rain::Item&, float);
    CEffect_Rain();
    auto Hit(_vector3<float>&);
    auto OnFrame();
    auto RayPick(_vector3<float> const&, _vector3<float> const&, float&, collide::rq_target);
    auto Render();
    auto RenewItem(CEffect_Rain::Item&, float, bool);
    auto p_allocate();
    auto p_create();
    auto p_destroy();
    auto p_free(CEffect_Rain::Particle*);
    auto p_insert(CEffect_Rain::Particle*, CEffect_Rain::Particle*&);
    auto p_remove(CEffect_Rain::Particle*, CEffect_Rain::Particle*&);
    auto p_size(CEffect_Rain::Particle*);
    ~CEffect_Rain();
};
