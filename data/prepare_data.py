"""Convert VibeVoice dataset to VieNeu-TTS finetune format."""
import json
import os
import shutil
import re

# Paths
JSONL = "/Users/sonpc/Documents/GitHub/VibeVoice/VibeVoice-community/thich_nhat_hanh_dataset/dataset.jsonl"
OUT_AUDIO = "finetune/dataset/raw_audio"
OUT_META = "finetune/dataset/metadata.csv"

os.makedirs(OUT_AUDIO, exist_ok=True)

lines = []
with open(JSONL, "r", encoding="utf-8") as f:
    for line in f:
        item = json.loads(line.strip())
        # Remove "Speaker 0: " prefix
        text = re.sub(r"^Speaker \d+:\s*", "", item["text"])
        audio_path = item["audio"]
        
        if os.path.exists(audio_path):
            fname = os.path.basename(audio_path)
            dst = os.path.join(OUT_AUDIO, fname)
            if not os.path.exists(dst):
                shutil.copy2(audio_path, dst)
            lines.append(f"{fname}|{text}")

with open(OUT_META, "w", encoding="utf-8") as f:
    f.write("\n".join(lines))

print(f"✅ Đã tạo {len(lines)} entries trong {OUT_META}")
print(f"✅ Audio files copied to {OUT_AUDIO}")
