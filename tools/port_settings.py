#!/usr/bin/env python3
"""Генерирует новые SettingsWidgets/SettingsPage/Theme для игр soc, cop, cs, ns, ts
из корневых файлов (дизайн Аномали) и исходников каждой игры в src/java.
Результат: games/<g>/{Theme,SettingsWidgets,SettingsPage}.java"""
import re, os, subprocess, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GAMES = ['soc', 'cop', 'cs', 'ns', 'ts']
LAM = re.compile(r'm\d+(lambda\$[A-Za-z0-9_$]*?)\$rustalker[a-z]+(\w+)')
NUM = re.compile(r'-?\b\d{6,}\b|0x[0-9A-Fa-f]{8}|m0lambda\S*|ExternalSyntheticLambda\d+')

def rd(p):
    return open(os.path.join(ROOT, p), encoding='utf8').read()

def norm(t, g):
    t = re.sub(r'ru\.stalker\.%s\b' % g, 'ru.stalker.anomaly', t)
    return LAM.sub(lambda m: 'm0' + m.group(1) + '$rustalkeranomaly' + m.group(2), t)

def n2(s):
    return NUM.sub('N', s)

def toks(s):
    return set(re.findall(r'[A-Za-z_]\w*', n2(s)))

NOISE = set('host host2 host3 host4 Host this i idx presetIndex tabIndex final view view3 view4 android R style Theme DeviceDefault Dialog Alert Theme_DeviceDefault_Dialog_Alert ACCENT_HI TEXT DIM SettingsWidgets ON_SURFACE PRIMARY ON_SURFACE_VAR OUTLINE SURFACE SURFACE_HIGH PRIMARY_CONTAINER N TRACK_EDGE SettingsPage setBackgroundColor int Override public java lang ExternalSyntheticLambda anomaly soc cop cs ns ts'.split())
NOISE |= {w for w in ()}

def gen_widgets(g):
    t = rd('SettingsWidgets.java')
    t = t.replace('ru.stalker.anomaly', 'ru.stalker.' + g)
    t = re.sub(r'Lang\.t\(([^()]*)\)', r'\1', t)
    return t

def gen_theme(g):
    return rd('Theme.java').replace('package ru.stalker.anomaly;', 'package ru.stalker.%s;' % g)

def gen_page(g):
    A = norm(rd('src/java/ru/stalker/anomaly/SettingsPage.java'), 'anomaly')
    R = norm(rd('SettingsPage.java'), 'anomaly')
    G = norm(rd('src/java/ru/stalker/%s/SettingsPage.java' % g), g)
    d = os.path.join('/tmp', 'port_' + g); os.makedirs(d, exist_ok=True)
    for k, v in (('R', R), ('A', A), ('G', G)):
        open(d + '/' + k, 'w', encoding='utf8').write(v)
    m = subprocess.run(['git', 'merge-file', '-p', '--diff3', d + '/R', d + '/A', d + '/G'],
                       capture_output=True, text=True).stdout
    pat = re.compile(r'<<<<<<< [^\n]*\n(.*?)\|\|\|\|\|\|\| [^\n]*\n(.*?)=======\n(.*?)>>>>>>> [^\n]*\n', re.S)
    log = []
    def rs(mo):
        r, a, gg = mo.group(1), mo.group(2), mo.group(3)
        if n2(gg) == n2(a):
            return r
        real = (toks(a) ^ toks(gg)) - NOISE
        real = {x for x in real if not x.endswith('__emblem')}
        if real:
            log.append(('G', sorted(real)[:8]))
            return gg
        log.append(('R', []))
        return r
    m = pat.sub(rs, m)
    # артефакты jadx
    m = m.replace('ru.stalker.anomaly', 'ru.stalker.' + g)
    m = m.replace('SettingsPage.Host.this.', 'SettingsPage.this.host.')
    m = m.replace('catch (IOException', 'catch (Exception')
    m = m.replace('SettingsPage.Bound.this.', 'bound.')
    m = m.replace('SettingsWidgets.SwitchView.this.performClick()', 'switchView.performClick()')
    m = m.replace('putInt("reports", r2 ? 1 : 0)', 'putInt("reports", z ? 1 : 0)')
    m = m.replace('android.R.style.Theme.DeviceDefault.Dialog.Alert', 'android.R.style.Theme_DeviceDefault_Dialog_Alert')
    # цвета игры -> общая палитра
    w = rd('src/java/ru/stalker/%s/SettingsWidgets.java' % g)
    def const(name):
        mm = re.search(r'static final int %s = (-?\d+);' % name, w)
        return mm.group(1) if mm else None
    for name, rep in (('TEXT', 'Theme.ON_SURFACE'), ('ACCENT_HI', 'Theme.PRIMARY'), ('DIM', 'Theme.ON_SURFACE_VAR')):
        c = const(name)
        if c:
            m = re.sub(r'(?<![\w.])%s(?![\w.])' % re.escape(c), rep, m)
    return m, log

def main():
    for g in GAMES:
        out = os.path.join(ROOT, 'games', g)
        os.makedirs(out, exist_ok=True)
        open(out + '/Theme.java', 'w', encoding='utf8').write(gen_theme(g))
        open(out + '/SettingsWidgets.java', 'w', encoding='utf8').write(gen_widgets(g))
        page, log = gen_page(g)
        open(out + '/SettingsPage.java', 'w', encoding='utf8').write(page)
        print(g, 'conflicts', len(log), 'G:', sum(1 for l in log if l[0] == 'G'),
              'leftover markers', page.count('<<<<<<<'))
if __name__ == '__main__':
    main()
