#!/usr/bin/env python3
"""usage: mix_sfx.py voice.wav events.json out.wav [sfxdir=sfx] [--lufs -14] [--tp -1.5] [--no-norm]
events.json = [{"t":1.16,"sfx":"impact","db":-6}, ...]  (db = extra attenuation; SFX files peak at -3 dBFS)
Rules baked in: SFX are SPARSE and QUIET. Default offset -14 dB under the voice, plus sidechain ducking while the voice speaks,
so SFX never fight the voiceover. Output length = voice length.
Loudness: the final mix is normalised to --lufs integrated (default -14) with true peak <= --tp dBTP (default -1.5):
two-pass linear loudnorm, then make-up gain into a limiter if the peak ceiling held the level back. Prints the measured result."""
import sys, json, subprocess, os, tempfile

args = [a for a in sys.argv[1:]]
def opt(name, default):
    if name in args:
        i = args.index(name); v = args[i + 1]; del args[i:i + 2]; return float(v)
    return default
LUFS, TP = opt("--lufs", -14.0), opt("--tp", -1.5)
NORM = "--no-norm" not in args
args = [a for a in args if a != "--no-norm"]
voice, ev, out = args[0:3]; sfxdir = args[3] if len(args) > 3 else "sfx"

def run(cmd): subprocess.run(cmd, check=True)
def measure(path):
    """Integrated loudness (LUFS) and true peak (dBTP) via ffmpeg loudnorm analysis."""
    r = subprocess.run(["ffmpeg", "-hide_banner", "-i", path, "-af", f"loudnorm=I={LUFS}:TP={TP}:LRA=11:print_format=json", "-f", "null", "-"], capture_output=True, text=True)
    t = r.stderr; return json.loads(t[t.rindex("{"):t.rindex("}") + 1])

events = json.load(open(ev))
dur = float(subprocess.check_output(["ffprobe","-v","error","-show_entries","format=duration","-of","csv=p=0",voice]))
ins = ["-i", voice]; fl = []; lab = []
for i, e in enumerate(events, 1):
    ins += ["-i", f"{sfxdir}/{e['sfx']}.wav"]
    ms = int(e["t"] * 1000)
    fl.append(f"[{i}:a]volume={e.get('db',-4)-14}dB,adelay={ms}|{ms}[s{i}]"); lab.append(f"[s{i}]")
fl.append("[0:a]asplit=2[v][vk]")
if lab:
    fl.append("".join(lab) + f"amix=inputs={len(lab)}:normalize=0,apad=whole_dur={dur}[sx]")
    fl.append("[sx][vk]sidechaincompress=threshold=0.02:ratio=8:attack=5:release=250[sd]")
    fl.append("[v][sd]amix=inputs=2:normalize=0,alimiter=limit=0.95[a]")
else:
    fl.append("[v]anull[a]")

tmpdir = tempfile.mkdtemp(prefix="mix_")
raw = os.path.join(tmpdir, "raw.wav") if NORM else out
run(["ffmpeg","-y","-v","error",*ins,"-filter_complex",";".join(fl),"-map","[a]","-t",str(dur),"-ar","48000",raw])

if NORM:
    m = measure(raw)
    lin = os.path.join(tmpdir, "lin.wav")
    run(["ffmpeg","-y","-v","error","-i",raw,"-af",
         f"loudnorm=I={LUFS}:TP={TP}:LRA=11:measured_I={m['input_i']}:measured_TP={m['input_tp']}:measured_LRA={m['input_lra']}:measured_thresh={m['input_thresh']}:offset={m['target_offset']}:linear=true",
         "-ar","48000",lin])
    m2 = measure(lin)
    short = LUFS - float(m2["input_i"])
    if short > 0.3:  # the peak ceiling limited the linear gain: add make-up gain into a true-peak-safe limiter
        lim = 10 ** ((TP - 0.9) / 20)  # sample-peak limit under the true-peak target (limiter + AAC add overshoot)
        run(["ffmpeg","-y","-v","error","-i",lin,"-af",f"volume={short:.2f}dB,alimiter=limit={lim:.3f}:level=false","-ar","48000",out])
    else:
        os.replace(lin, out)
    m3 = measure(out)
    print(f"loudness: {float(m3['input_i']):.1f} LUFS integrated, true peak {float(m3['input_tp']):.1f} dBTP (target {LUFS:g} LUFS, <= {TP:g} dBTP)")
print("mixed", out, round(dur,2), "s,", len(events), "sfx events")
