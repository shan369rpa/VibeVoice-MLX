# Dataset Thích Nhất Hạnh

## Tổng quan

| Hạng mục | Thông tin |
|---|---|
| **Nguồn** | VibeVoice-community dataset |
| **Tổng số segments gốc** | 256 audio files |
| **Sau lọc (≥5s, ≥4 từ)** | 241 audio files |
| **Format âm thanh** | WAV, 16kHz mono |
| **Thời lượng trung bình** | ~15 giây/segment |
| **Tổng thời lượng** | ~60 phút |

## Đường dẫn Audio

Audio files nằm tại:
```
VibeVoice-community/thich_nhat_hanh_dataset/
```

## Files trong thư mục này

| File | Mô tả |
|---|---|
| `thichnhathanh.list` | Danh sách 241 segments đã lọc, format GPT-SoVITS |
| `prepare_data.py` | Script chuyển đổi JSONL → format huấn luyện |

## Format `thichnhathanh.list`

Mỗi dòng theo format GPT-SoVITS:
```
/đường/dẫn/tuyệt/đối/segment_XXXX.wav|ThichNhatHanh|en|Nội dung transcript
```

> **Lưu ý:** Language tag dùng `en` thay vì `vi` vì GPT-SoVITS không hỗ trợ `vi` natively.  
> Với F5-TTS, file này cũng có thể dùng bằng cách đọc trực tiếp cột audio path và transcript.

## Cách tái tạo `thichnhathanh.list`

```bash
python data/prepare_data.py
```

Script sẽ:
1. Đọc dataset JSONL từ `VibeVoice-community/`
2. Lọc bỏ segments < 5 giây hoặc < 4 từ (dùng librosa)
3. Xuất ra `data/thichnhathanh.list`

## Ref Audio (cho zero-shot cloning)

File giọng Sư Ông dùng làm reference:
```
samples/reference/vi-ThichNhatHanh_man.wav
```

Chọn đoạn này vì:
- Âm thanh sạch, không có nhạc nền
- Đủ dài (~15 giây) để model học được timbre
- Thể hiện rõ đặc trưng giọng Huế và nhịp điệu thiền
