// «Народная солянка»: portals_rift_common.h мода (DX11) перенесён на GL преобразователем port_portals.py с правками под GLSL ES
#ifndef PORTALS_RIFT_COMMON_H
#define PORTALS_RIFT_COMMON_H

struct portals_rift_field
{
    float center;
    float left_edge;
    float right_edge;
    float shape_distance;
    float revealed;
    float expansion;
    float zipper_front;
};

float portals_rift_travel_progress(float progress)
{
    // Runtime progress covers four seconds.  The Electra waits for 2.0 s and
    // then traverses the visible rift in 0.7 s (0.175 of normalized progress).
    // Smoothstep is duplicated in Lua so the particle and shader head remain
    // locked together instead of visibly chasing two independent timelines.
    float travel = saturate((progress - 0.500) / 0.175);
    return travel * travel * (3.0 - 2.0 * travel);
}

float portals_rift_arrival_scale(float remaining_progress)
{
    // Arrival is not the opening timeline in reverse.  Keep the complete torn
    // aperture and contract the whole field toward its centre.  Smoothstep
    // leaves a readable open hole at the start, accelerates through the middle
    // and hands a small, numerically safe remnant to the terminal point flash.
    float progress = saturate(remaining_progress);
    float eased = progress * progress * (3.0 - 2.0 * progress);
    return lerp(0.012, 1.0, eased);
}

float portals_rift_spike(float y, float seed, float side)
{
    // Sparse, outward-only needles extend the old jagged silhouette.  Each
    // occupies only a thin vertical slice but can project much farther than
    // the broad FBM edge, producing long stalagmite-like teeth without turning
    // the whole aperture into noisy fur.
    float coordinate = (y + 0.940) * 7.0 + side * 0.370;
    float cell = floor(coordinate);
    float within = frac(coordinate);
    float center = lerp(
        0.150,
        0.850,
        portals_hash11(cell * 17.31 + seed * 11.7 + side * 37.0)
    );
    float half_width = lerp(
        0.040,
        0.085,
        portals_hash11(cell * 23.17 + seed * 19.1 - side * 29.0)
    );
    float needle = saturate(1.0 - abs(within - center) / half_width);
    needle = needle * needle * needle;
    float enabled = step(
        0.520,
        portals_hash11(cell * 31.71 + seed * 7.3 + side * 53.0)
    );
    float spike_length = lerp(
        0.110,
        0.300,
        portals_hash11(cell * 41.13 + seed * 5.9 - side * 71.0)
    );
    return needle * enabled * spike_length;
}

portals_rift_field portals_build_rift(float2 local, float progress, float seed)
{
    portals_rift_field field;
    float y = local.y;
    float normalized_seed = frac(seed * 0.1031 + 0.137);
    float low = portals_fbm1(y * 2.85 + normalized_seed * 31.0) - 0.5;
    float high = portals_fbm1(y * 8.70 + normalized_seed * 73.0) - 0.5;
    field.center = low * 0.075 + high * 0.026;

    // Force both ends to converge to a true point.  The broad power curve keeps
    // the established torn side silhouette, while the short linear wedge at
    // either end replaces the old minimum-width oval cap with a glass-shard tip.
    float tip_clearance = max(0.0, 0.900 - abs(y));
    float broad_taper = pow(saturate(tip_clearance / 0.900), 0.48);
    float shard_tip = saturate(tip_clearance / 0.140);
    float final_half_width = 0.670 * broad_taper * shard_tip;
    // The aperture opens in the wake of the descending Electra rather than as
    // one global scale-up.  Slices widen after the head has passed; a short
    // settling phase finishes the very bottom after the 0.7-second traversal.
    float travel = portals_rift_travel_progress(progress);
    float slice_position = saturate((y + 0.900) / 1.800);
    float wake_clock = saturate((travel - slice_position) / 0.160);
    float settle_clock = saturate((progress - 0.675) / 0.125);
    float expansion_clock = max(wake_clock, settle_clock);
    field.expansion = 1.0 - pow(1.0 - expansion_clock, 3.0);
    float live_half_width = lerp(0.0014, final_half_width, field.expansion);

    // Independent left/right noise avoids the symmetrical painted-oval look.
    float left_jag = (portals_fbm1(y * 11.3 + normalized_seed * 97.0) - 0.5) * 0.110;
    float right_jag = (portals_fbm1(y * 13.7 + normalized_seed * 131.0) - 0.5) * 0.105;
    float micro_left = (portals_noise1(y * 38.0 + normalized_seed * 211.0) - 0.5) * 0.030;
    float micro_right = (portals_noise1(y * 41.0 + normalized_seed * 263.0) - 0.5) * 0.030;
    float left_spike = portals_rift_spike(y, normalized_seed, -1.0);
    float right_spike = portals_rift_spike(y, normalized_seed, 1.0);
    // Suppress only the very last edge teeth as the sides meet.  Without this
    // gate a long random spike can turn the mathematical point into a blunt cap.
    float tip_detail_gate = shard_tip * shard_tip;
    field.left_edge = field.center - live_half_width
        + (left_jag + micro_left - left_spike)
            * field.expansion * tip_detail_gate;
    field.right_edge = field.center + live_half_width
        + (right_jag + micro_right + right_spike)
            * field.expansion * tip_detail_gate;

    float horizontal_distance = max(
        field.left_edge - local.x,
        local.x - field.right_edge
    );
    float vertical_distance = abs(y) - 0.900;
    field.shape_distance = max(horizontal_distance, vertical_distance);

    // Texture-space Y grows from the top of the quad toward the bottom.  Reveal
    // the part above the moving front; the old comparison produced the
    // user-visible bottom-to-top motion despite its misleading comment.
    float reveal_progress = travel;
    field.zipper_front = lerp(-0.915, 0.915, reveal_progress);
    field.revealed = (1.0 - smoothstep(
        field.zipper_front - 0.020,
        field.zipper_front + 0.035,
        y
    ))
        * (1.0 - smoothstep(0.895, 0.915, abs(y)));
    return field;
}

float portals_rift_branch(
    float2 local,
    portals_rift_field field,
    float seed,
    float branch_index
)
{
    // 51.6 Hz is exactly 3x the 0.13.1 cadence: one procedural lightning pose
    // lasts roughly 19.4 ms. Shape hashes below deliberately alter curvature,
    // spatial frequencies, direction and optional forks, not merely position.
    float time_cell = floor(timers.x * 51.60);
    float random_value = portals_hash11(time_cell * 7.31 + seed * 13.7 + branch_index * 41.0);
    float is_on = step(0.46, random_value);
    float y0 = lerp(-0.68, 0.68, portals_hash11(time_cell * 5.7 + seed * 19.0 + branch_index * 83.0));
    float dy = local.y - y0;
    float reach_length = lerp(
        0.135,
        0.260,
        portals_hash11(time_cell * 11.9 + seed * 23.0 + branch_index * 61.0)
    );
    float reach = 1.0 - smoothstep(0.014, reach_length, abs(dy));
    float side = (portals_hash11(seed * 31.0 + time_cell + branch_index * 17.0) > 0.5)
        ? 1.0
        : -1.0;
    float edge = (side > 0.0) ? field.right_edge : field.left_edge;

    float shape_key = time_cell * 13.17 + seed * 43.0 + branch_index * 97.0;
    float slope = lerp(0.72, 2.55, portals_hash11(shape_key + 3.0));
    float bend_frequency = lerp(27.0, 104.0, portals_hash11(shape_key + 11.0));
    float secondary_frequency = lerp(9.0, 43.0, portals_hash11(shape_key + 19.0));
    float bend_amplitude = lerp(0.010, 0.050, portals_hash11(shape_key + 29.0));
    float secondary_amplitude = lerp(0.004, 0.022, portals_hash11(shape_key + 37.0));
    float bend_phase = portals_hash11(shape_key + 47.0) * 6.283185;
    float secondary_phase = portals_hash11(shape_key + 53.0) * 6.283185;
    float curvature = lerp(-2.4, 2.4, portals_hash11(shape_key + 59.0));
    float vertical_polarity = (portals_hash11(shape_key + 67.0) > 0.5) ? 1.0 : -1.0;
    float one_sided_mix = step(0.58, portals_hash11(shape_key + 71.0));
    float directional_reach = smoothstep(-0.018, 0.025, dy * vertical_polarity);
    reach *= lerp(1.0, directional_reach, one_sided_mix);

    float bend = sin(dy * bend_frequency + bend_phase) * bend_amplitude
        + sin(dy * secondary_frequency + secondary_phase) * secondary_amplitude;
    float curved_offset = abs(dy) * slope + dy * dy * curvature + bend;
    float branch_x = edge + side * (
        curved_offset * lerp(0.82, 1.22, random_value)
    );
    float branch_line = portals_line_aa(abs(local.x - branch_x), 0.0042);

    float fork_key = portals_hash11(shape_key + 79.0);
    float fork_start = lerp(0.035, 0.105, portals_hash11(shape_key + 83.0));
    float fork_clock = smoothstep(fork_start, fork_start + 0.025, abs(dy));
    float fork_slope = lerp(0.45, 1.65, portals_hash11(shape_key + 89.0));
    float fork_wobble = sin(
        dy * lerp(31.0, 87.0, portals_hash11(shape_key + 101.0))
        + portals_hash11(shape_key + 107.0) * 6.283185
    ) * 0.013;
    float fork_x = branch_x + side * (
        max(0.0, abs(dy) - fork_start) * fork_slope + fork_wobble
    );
    float fork_line = portals_line_aa(abs(local.x - fork_x), 0.0032)
        * fork_clock * step(0.54, fork_key);
    return max(branch_line, fork_line * 0.82) * reach * is_on * field.revealed;
}

#endif
