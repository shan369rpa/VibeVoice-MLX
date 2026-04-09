# Tinh Chỉnh LoRA cho VibeVoice ASR

Thư mục này chứa các script cho tinh chỉnh LoRA (Low-Rank Adaptation) mô hình VibeVoice ASR.

## Yêu Cầu

```bash
# Cài vibevoice trước
pip install -e .

pip install peft
```

## Bộ Dữ Liệu Mẫu

> **Lưu ý**: `toy_dataset/` trong thư mục này chứa **âm thanh tổng hợp được tạo bởi VibeVoice TTS** chỉ cho mục đích demo. Đây KHÔNG phải bộ dữ liệu tinh chỉnh đầy đủ.
>
> Khi sử dụng dữ liệu riêng, bạn nên:
> - Chuẩn bị bản ghi âm thực với bản phiên âm chính xác
> - Điều chỉnh siêu tham số (learning rate, epochs, LoRA rank) dựa trên kích thước bộ dữ liệu và lĩnh vực
> - Cân nhắc chất lượng âm thanh và sự đa dạng người nói trong dữ liệu

## Định Dạng Dữ Liệu

Dữ liệu huấn luyện nên được tổ chức thành các cặp file âm thanh và nhãn JSON trong cùng thư mục:

```
toy_dataset/
├── 0.mp3
├── 0.json
├── 1.mp3
├── 1.json
└── ...
```

### Định Dạng Nhãn JSON

Mỗi file JSON nên có cấu trúc sau:

```json
{
  "audio_duration": 351.73,
  "audio_path": "0.mp3",
  "segments": [
    {
      "speaker": 0,
      "text": "Xin chào mọi người, chào mừng quay trở lại...",
      "start": 0.0,
      "end": 38.68
    },
    {
      "speaker": 1,
      "text": "Cảm ơn đã mời tôi...",
      "start": 38.75,
      "end": 77.88
    }
  ],
  "customized_context": ["Tea Brew", "Aiden Host", "The property is near Meter Street."]  // tùy chọn, thuật ngữ chuyên ngành hoặc câu ngữ cảnh
}
```

## Huấn Luyện

### Cơ Bản

```bash
# 1 GPU
torchrun --nproc_per_node=1 lora_finetune.py \
    --model_path microsoft/VibeVoice-ASR \
    --data_dir ./toy_dataset \
    --output_dir ./output \
    --num_train_epochs 3 \
    --per_device_train_batch_size 1 \
    --learning_rate 1e-4 \
    --bf16 \
    --report_to none

# GPU cụ thể (ví dụ: GPU 0,1,2,3)
CUDA_VISIBLE_DEVICES=0,1,2,3 torchrun --nproc_per_node=4 lora_finetune.py \
    --model_path microsoft/VibeVoice-ASR \
    --data_dir ./toy_dataset \
    --output_dir ./output \
    --num_train_epochs 3 \
    --per_device_train_batch_size 1 \
    --learning_rate 1e-4 \
    --bf16 \
    --report_to none
```

### Đầy Đủ Tùy Chọn

Script sử dụng `TrainingArguments` của HuggingFace, nên tất cả tùy chọn chuẩn đều khả dụng:

```bash
torchrun --nproc_per_node=4 lora_finetune.py \
    --model_path microsoft/VibeVoice-ASR \
    --data_dir ./toy_dataset \
    --output_dir ./output \
    --lora_r 16 \
    --lora_alpha 32 \
    --lora_dropout 0.05 \
    --num_train_epochs 3 \
    --per_device_train_batch_size 1 \
    --gradient_accumulation_steps 4 \
    --learning_rate 1e-4 \
    --warmup_ratio 0.1 \
    --weight_decay 0.01 \
    --max_grad_norm 1.0 \
    --logging_steps 10 \
    --save_steps 100 \
    --gradient_checkpointing \
    --bf16 \
    --report_to none
```

### Tham Số Chính

| Tham số | Mặc định | Mô tả |
|---------|----------|-------|
| `--lora_r` | 16 | Hạng LoRA (thấp hơn = ít tham số, cao hơn = biểu diễn mạnh hơn) |
| `--lora_alpha` | 32 | Hệ số tỷ lệ LoRA (thường gấp 2 lần rank) |
| `--lora_dropout` | 0.05 | Dropout cho các lớp LoRA |
| `--per_device_train_batch_size` | 8 | Kích thước batch mỗi thiết bị |
| `--gradient_accumulation_steps` | 1 | Batch hiệu quả = batch_size × grad_accum |
| `--learning_rate` | 5e-5 | Tốc độ học (1e-4 đến 2e-4 thường cho LoRA) |
| `--gradient_checkpointing` | False | Bật để giảm sử dụng bộ nhớ |
| `--use_customized_context` | True | Thêm customized_context từ JSON làm ngữ cảnh bổ sung |
| `--max_audio_length` | None | Bỏ qua âm thanh dài hơn mức này (giây) |

## Suy Luận với Mô Hình Đã Tinh Chỉnh

```bash
python inference_lora.py \
    --base_model microsoft/VibeVoice-ASR \
    --lora_path ./output \
    --audio_file ./toy_dataset/0.mp3 \
    --context_info "Tea Brew, Aiden Host"
```

## Gộp Trọng Số LoRA (Tùy chọn)

Để gộp trọng số LoRA vào mô hình gốc cho suy luận nhanh hơn:

```python
from peft import PeftModel

# Tải mô hình gốc + LoRA
model = VibeVoiceASRForConditionalGeneration.from_pretrained("microsoft/VibeVoice-ASR", ...)
model = PeftModel.from_pretrained(model, "./output")

# Gộp và lưu
model = model.merge_and_unload()
model.save_pretrained("./merged_model")
```
