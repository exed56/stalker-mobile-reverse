// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class clientdata_proxy {
public:
    clientdata_proxy(file_transfer::server_site*);
    auto download_config_callback(file_transfer::receiving_status_t, unsigned int, unsigned int);
    auto download_screenshot_callback(file_transfer::receiving_status_t, unsigned int, unsigned int);
    auto is_active();
    auto make_config_dump(ClientID const&, ClientID const&);
    auto make_screenshot(ClientID const&, ClientID const&);
    auto notify_admin(clientdata_event_t, char const*);
    auto save_proxy_config();
    auto save_proxy_screenshot();
    auto upload_file_callback(file_transfer::sending_status_t, unsigned int, unsigned int);
    ~clientdata_proxy();
};
