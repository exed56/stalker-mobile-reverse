// «Народная солянка»: portals_coordinate_grid_base.h мода (DX11) перенесён на GL преобразователем port_portals.py с правками под GLSL ES
#ifndef PORTALS_COORDINATE_GRID_AXIS
#error PORTALS_COORDINATE_GRID_AXIS must be defined before including this file
#endif

uniform float4 portals_coordinate_fx;

portals_out portals_main(portals_v2p pin, bool is_front_face)
{
    portals_out pout;
    float progress = saturate(portals_coordinate_fx.x);
    float enabled = saturate(portals_coordinate_fx.y);
    float2 local = pin.tc0 * 2.0 - 1.0;

#if PORTALS_COORDINATE_GRID_AXIS == 0
    const float phase_start = 0.055;
    const float scan_end = 0.305;
    const float2 cells = float2(8.0, 14.0);
    const float3 axis_color = float3(0.16, 1.80, 0.68);
    float scan_coordinate = pin.tc0.x;
#elif PORTALS_COORDINATE_GRID_AXIS == 1
    const float phase_start = 0.235;
    const float scan_end = 0.485;
    const float2 cells = float2(12.0, 8.0);
    const float3 axis_color = float3(0.28, 2.05, 0.48);
    float scan_coordinate = pin.tc0.y;
#else
    const float phase_start = 0.415;
    const float scan_end = 0.665;
    const float2 cells = float2(10.0, 16.0);
    const float3 axis_color = float3(0.52, 2.20, 0.32);
    float scan_coordinate = (pin.tc0.x + pin.tc0.y) * 0.5;
#endif

    float phase_in = smoothstep(phase_start, phase_start + 0.055, progress);
    // Completed planes remain faintly resident until all three coexist as a
    // transparent orthogonal cell. They then disappear together while the
    // three final frames settle at their 18 cm depth offsets.
    float phase_out = 1.0 - smoothstep(0.705, 0.775, progress);
    float phase = phase_in * phase_out * enabled;
    float normalized_phase = saturate((progress - phase_start) / (scan_end - phase_start));
    float scan_gate = 1.0 - smoothstep(scan_end - 0.020, scan_end + 0.045, progress);

    float2 grid_fraction = frac(pin.tc0 * cells);
    float2 grid_distance = min(grid_fraction, 1.0 - grid_fraction);
    float line_x = portals_line_aa(grid_distance.x, 0.022);
    float line_y = portals_line_aa(grid_distance.y, 0.022);
    float grid = saturate(line_x + line_y);

    float border = max(
        portals_line_aa(abs(abs(local.x) - 0.985), 0.007),
        portals_line_aa(abs(abs(local.y) - 0.985), 0.007)
    );
    float scan_position = normalized_phase;
    float scan_band = (1.0 - smoothstep(0.020, 0.080, abs(scan_coordinate - scan_position)))
        * scan_gate;
    float exact_cross = portals_line_aa(abs(local.x), 0.004)
        + portals_line_aa(abs(local.y), 0.004);

    float alpha = phase * saturate(0.080 + grid * 0.46 + border * 0.62
        + scan_band * 0.72 + exact_cross * 0.20);
    float3 color = axis_color * phase
        * (0.10 + grid * 0.92 + border * 1.20 + scan_band * 1.75
            + exact_cross * 0.35);

    ns_clip(alpha - (1.0 / 255.0));
    pout.main = float4(color * pin.fog * pin.fog, alpha);
    float emissive = saturate((grid + border + scan_band * 1.8) * phase);
    pout.additional = float4(0.0, emissive, 0.0, emissive);
    return pout;
}
