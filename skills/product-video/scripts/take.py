# The ltx-2-mlx command line, plus SAVE_LATENT / LOAD_LATENT to keep a take and refine it at full size.
# Python because the model library is Python-only.
import os, sys
import mlx.core as mx
from ltx_pipelines_mlx import distilled as d

orig = d.DistilledPipeline.generate_two_stage

def run(self, *a, **k):
    src = os.environ.get("LOAD_LATENT")
    if src:
        t = mx.load(src)
        v, dims = self.video_patchifier.patchify(t["video"])
        au, _ = self.audio_patchifier.patchify(t["audio"])
        k["stage1"] = d.Stage1Result(v, au, None, dims, [], None, None, None, None, None)
    video, audio = orig(self, *a, **k)
    dst = os.environ.get("SAVE_LATENT")
    if dst:
        mx.save_safetensors(dst, {"video": video, "audio": audio})
    return video, audio

d.DistilledPipeline.generate_two_stage = run
from ltx_pipelines_mlx.cli import main
sys.exit(main())
