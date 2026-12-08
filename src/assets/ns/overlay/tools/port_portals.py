import re, sys, os
R, G = sys.argv[1], sys.argv[2]
HDR = "// «Народная солянка»: %s мода (DX11) перенесён на GL преобразователем port_portals.py с правками под GLSL ES\n"

def conv(t):
    t = t.replace('[branch]', '')
    t = re.sub(r'\binput\b', 'pin', t)
    t = re.sub(r'\boutput\b', 'pout', t)
    t = re.sub(r'\bactive\b', 'is_on', t)
    t = re.sub(r'(\w+)\.SampleLevel\(\w+,\s*', r'textureLod(\1, ', t)
    t = re.sub(r'(\w+)\.Sample\(\w+,\s*', r'tex2D(\1, ', t)
    t = re.sub(r'\bddx\b', 'dFdx', t); t = re.sub(r'\bddy\b', 'dFdy', t)
    t = re.sub(r'\batan2\b', 'atan', t)
    t = re.sub(r'(\d\.\d*)[fh]\b', r'\1', t)
    t = re.sub(r'(\d)[fh]\b', r'\1.0', t)
    t = re.sub(r'\b(luminance|neutral)\.xxx\b', r'float3(\1)', t)
    t = re.sub(r'\b(luminance|neutral)\.xx\b', r'float2(\1)', t)
    t = re.sub(r'pow\(saturate\(destination\),\s*([\d.]+)\)', r'pow(saturate(destination), float3(\1))', t)
    t = re.sub(r'\bclip\(', 'ns_clip(', t)
    t = re.sub(r'\beye_position_lerp\b', 'eye_position', t)
    t = t.replace(': SV_Target0', '').replace(': SV_Target1', '')
    # точки входа
    t = re.sub(r'portals_out main\(portals_v2p pin, bool is_front_face : SV_IsFrontFace\) : SV_Target',
               'portals_out portals_main(portals_v2p pin, bool is_front_face)', t)
    t = re.sub(r'portals_out main\(portals_v2p pin\) : SV_Target',
               'portals_out portals_main(portals_v2p pin, bool is_front_face)', t)
    t = re.sub(r'p_particle_out main\(v2p I, bool is_front_face : SV_IsFrontFace\) : SV_Target',
               'portals_out portals_main(portals_v2p I, bool is_front_face)', t)
    t = re.sub(r'p_particle_out main\(v2p I\) : SV_Target',
               'portals_out portals_main(portals_v2p I, bool is_front_face)', t)
    t = re.sub(r'\bp_particle_out\b', 'portals_out', t)
    # искажение: одна цель
    t = re.sub(r'float4 main\(portals_v2p pin\) : SV_Target\s*\{', 'portals_out portals_main(portals_v2p pin, bool is_front_face)\n{\n    portals_out ns_o; ns_o.additional = float4(0.0);', t)
    # свои структуры частиц мода — убрать, вход даёт общий заголовок
    t = re.sub(r'struct v2p\s*\{.*?\};\s*', '', t, flags=re.S)
    t = re.sub(r'struct portals_out\s*\{.*?\};\s*', '', t, flags=re.S)
    t = re.sub(r'#ifdef USE_SOFT_PARTICLES.*?#endif\s*', '', t, flags=re.S)
    t = re.sub(r'#define DEPTH_EPSILON.*\n', '', t)
    t = t.replace('#include "common.h"\n', '')
    t = t.replace('#include "portals_visual_common.h"\n', '')
    return t

def write(name, body, world, pre=''):
    out = HDR % name
    if name.endswith('.ps'):
        out += '#include "common.h"\n' + ('#define PORTALS_WORLD_INPUT\n' if world else '') + pre + '#include "portals_visual_common.h"\n'
    out += body
    open(os.path.join(G, name), 'w', encoding='utf-8').write(out)

for h in ['portals_rift_common.h', 'portals_coordinate_grid_base.h']:
    write(h, conv(open(os.path.join(R, h), encoding='utf-8').read()), False)
for p, world in [('portals_coordinate_frame.ps',1),('portals_coordinate_grid_x.ps',1),('portals_coordinate_grid_y.ps',1),
                 ('portals_coordinate_grid_z.ps',1),('portals_coordinate_view.ps',1),('portals_rift_view.ps',1),
                 ('portals_rift_distort.ps',1),('portals_view.ps',0),('portals_strelok_door.ps',0)]:
    write(p, conv(open(os.path.join(R, p), encoding='utf-8').read()), world)
# выход из портала — та же линза со своим параметром
write('portals_arrival_view.ps', conv(open(os.path.join(R, 'portals_view.ps'), encoding='utf-8').read()), 0,
      '#define PORTALS_ARRIVAL_VIEW 1\n#define portals_fx portals_arrival_fx\n')
