// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptSound {
public:
    auto ApplyGain() const;
    auto AttachTail(char const*);
    CScriptSound(char const*, ESoundTypes);
    CScriptSound(char const*, ESoundTypes, int);
    auto FileNotFound(char const*) const;
    auto GetFrequency() const;
    auto GetMaxDistance() const;
    auto GetMinDistance() const;
    auto GetPosition() const;
    auto GetVolume() const;
    auto IsPlaying() const;
    auto Length();
    auto NoSoundReport() const;
    auto Play(CScriptGameObject*);
    auto Play(CScriptGameObject*, float);
    auto Play(CScriptGameObject*, float, int);
    auto PlayAtPos(CScriptGameObject*, _vector3<float> const&);
    auto PlayAtPos(CScriptGameObject*, _vector3<float> const&, float);
    auto PlayAtPos(CScriptGameObject*, _vector3<float> const&, float, int);
    auto PlayNoFeedback(CScriptGameObject*, unsigned int, float, _vector3<float>, float);
    auto SetFrequency(float);
    auto SetGain(float, float);
    auto SetMaxDistance(float);
    auto SetMinDistance(float);
    auto SetPosition(_vector3<float> const&);
    auto SetVolume(float);
    auto Stop();
    auto StopAllScriptSounds();
    auto StopDeferred();
    auto script_register(lua_State*);
    ~CScriptSound();
};
