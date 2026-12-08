// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptParticles {
public:
    CScriptParticles(char const*);
    auto IsLooped() const;
    auto IsPlaying() const;
    auto LastPosition() const;
    auto LoadPath(char const*);
    auto MoveTo(_vector3<float> const&, _vector3<float> const&);
    auto PausePath(bool);
    auto Play();
    auto PlayAtPos(_vector3<float> const&);
    auto SetDirection(_vector3<float> const&);
    auto SetOrientation(float, float, float);
    auto StartPath(bool);
    auto Stop();
    auto StopDeferred();
    auto StopPath();
    auto script_register(lua_State*);
    ~CScriptParticles();
};
