// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEnvironment {
public:
    auto AppendEnvAmb(shared_str const&, CInifile const*);
    CEnvironment();
    auto ChangeGameTime(float);
    auto ED_Reload();
    auto Invalidate();
    auto NormalizeTime(float);
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto OnFrame();
    auto RenderClouds();
    auto RenderFlares();
    auto RenderLast();
    auto RenderSky();
    auto SelectEnv(CEnvironment::EnvVec*, CEnvDescriptor*&, float);
    auto SelectEnvs(CEnvironment::EnvVec*, CEnvDescriptor*&, CEnvDescriptor*&, float);
    auto SelectEnvs(float);
    auto SetGameTime(float, float);
    auto SetWeather(shared_str, bool);
    auto SetWeatherFX(shared_str);
    auto SplitTime(float, unsigned int&, unsigned int&, unsigned int&) const;
    auto StartWeatherFXFromTime(shared_str, float);
    auto StopWFX();
    auto TimeDiff(float, float);
    auto TimeWeight(float, float, float);
    auto create_descriptor(shared_str const&, CInifile const*, char const*);
    auto lerp();
    auto load();
    auto load_level_specific_ambients();
    auto load_weather_effects();
    auto load_weathers();
    auto mods_load();
    auto mods_unload();
    auto on_tool_frame();
    auto save() const;
    auto save_weather_effects(CInifile*) const;
    auto save_weathers(CInifile*) const;
    auto sort_env_etl_pred(CEnvDescriptor const*, CEnvDescriptor const*);
    auto sort_env_pred(CEnvDescriptor const*, CEnvDescriptor const*);
    auto unload();
    ~CEnvironment();
};
