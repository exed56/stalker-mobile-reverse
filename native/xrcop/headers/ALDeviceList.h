// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ALDeviceList {
public:
    ALDeviceList();
    auto Enumerate();
    auto GetDeviceName(unsigned long) const;
    auto GetDeviceVersion(unsigned long, int*, int*);
    auto IterateAndAddDevicesString(char const*);
    auto SelectBestDevice();
};
