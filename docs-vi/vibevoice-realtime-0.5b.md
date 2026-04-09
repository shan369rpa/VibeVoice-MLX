<div align="center">

## 🎙️ VibeVoice-Realtime: TTS Dạng Dài Thời Gian Thực với Đầu Vào Streaming
[![Hugging Face](https://img.shields.io/badge/HuggingFace-Collection-orange?logo=huggingface)](https://huggingface.co/microsoft/VibeVoice-Realtime-0.5B)
[![Colab](https://img.shields.io/badge/Run-Colab-orange?logo=googlecolab)](https://colab.research.google.com/github/microsoft/VibeVoice/blob/main/demo/vibevoice_realtime_colab.ipynb)
</div>

VibeVoice-Realtime là mô hình chuyển văn bản thành giọng nói **thời gian thực nhẹ**, hỗ trợ **đầu vào văn bản streaming** và **tạo giọng nói dạng dài ổn định**. Nó có thể dùng để xây dựng dịch vụ TTS thời gian thực, đọc luồng dữ liệu trực tiếp, và cho phép các LLM khác nhau bắt đầu nói từ những token đầu tiên (cắm mô hình bạn thích vào) trước khi câu trả lời hoàn chỉnh được tạo. Nó tạo ra giọng nói nghe được đầu tiên trong khoảng **~200 mili giây** (phụ thuộc phần cứng).

**Mô hình:** [VibeVoice-Realtime-0.5B](https://huggingface.co/microsoft/VibeVoice-Realtime-0.5B)<br>
**Colab:** [Link](https://colab.research.google.com/github/microsoft/VibeVoice/blob/main/demo/vibevoice_realtime_colab.ipynb)<br>


> Lưu ý (khám phá đa ngôn ngữ): Mặc dù mô hình chủ yếu được xây dựng cho tiếng Anh, chúng tôi nhận thấy nó vẫn thể hiện mức độ khả năng đa ngôn ngữ nhất định — và thậm chí hoạt động khá tốt ở một số ngôn ngữ. Chúng tôi cung cấp chín ngôn ngữ bổ sung (Đức, Pháp, Ý, Nhật, Hàn, Hà Lan, Ba Lan, Bồ Đào Nha và Tây Ban Nha) để người dùng khám phá. Các hành vi đa ngôn ngữ này chưa được kiểm thử kỹ lưỡng; sử dụng cẩn thận.

Mô hình sử dụng thiết kế xen kẽ, theo cửa sổ: nó mã hóa dần các đoạn văn bản đến trong khi song song tiếp tục tạo latent âm thanh dựa trên diffusion từ ngữ cảnh trước đó. Không giống các biến thể dạng dài đa người nói đầy đủ, mô hình streaming này loại bỏ semantic tokenizer và chỉ dựa vào acoustic tokenizer hiệu quả hoạt động ở tốc độ khung hình siêu thấp (7.5 Hz).

Tính năng chính:
- Kích thước tham số: 0.5B (thân thiện triển khai)
- TTS thời gian thực (~200 mili giây độ trễ âm thanh đầu tiên)
- Đầu vào văn bản streaming
- Tạo giọng nói dạng dài ổn định
- Cửa sổ ngữ cảnh 8k (~10 phút tạo âm thanh)

Biến thể thời gian thực này chỉ hỗ trợ một người nói. Để tạo giọng nói hội thoại đa người nói, vui lòng sử dụng các mô hình VibeVoice khác (biến thể dạng dài đa người nói). Mô hình hiện chỉ dành cho giọng nói tiếng Anh; các ngôn ngữ khác có thể cho kết quả không lường trước.

Để giảm thiểu rủi ro deepfake và đảm bảo độ trễ thấp cho đoạn giọng nói đầu tiên, voice prompt được cung cấp dưới dạng nhúng (embedded format). Người dùng cần tùy chỉnh giọng nói vui lòng liên hệ đội ngũ. Phạm vi người nói khả dụng cũng sẽ được mở rộng.


### 📋 Danh Sách Việc Cần Làm

- [√] Thêm nhiều giọng nói (mở rộng người nói/nhịp giọng khả dụng)
- [ ] Triển khai chức năng đầu vào văn bản streaming để cung cấp token mới khi âm thanh vẫn đang được tạo
- [ ] Gộp mô hình vào thư viện `transformers` chính thức của HuggingFace


## Kết Quả

Mô hình đạt hiệu suất đáng hài lòng trên các benchmark câu ngắn, trong khi mô hình tập trung hơn vào tạo giọng nói dạng dài.

### Hiệu suất TTS zero-shot trên tập LibriSpeech test-clean

| Mô hình | WER (%) ↓ | Độ Tương Đồng Người Nói ↑ |
|---------|-----------|---------------------------|
| VALL-E 2 | 2.40 | 0.643 |
| Voicebox | 1.90 | 0.662 |
| MELLE | 2.10 | 0.625 |
| **VibeVoice-Realtime-0.5B** | 2.00 | 0.695 |

### Hiệu suất TTS zero-shot trên tập SEED test-en

| Mô hình | WER (%) ↓ | Độ Tương Đồng Người Nói ↑ |
|---------|-----------|---------------------------|
| MaskGCT | 2.62 | 0.714 |
| Seed-TTS | 2.25 | 0.762 |
| FireRedTTS | 3.82 | 0.460 |
| SparkTTS | 1.98 | 0.584 |
| CosyVoice2 | 2.57 | 0.652 |
| **VibeVoice-Realtime-0.5B** | 2.05 | 0.633 |


## Cài Đặt
Chúng tôi khuyến nghị sử dụng NVIDIA Deep Learning Container để quản lý môi trường CUDA.

1. Khởi chạy docker
```bash
# NVIDIA PyTorch Container 24.07 / 24.10 / 24.12 đã được xác nhận.
# Các phiên bản sau cũng tương thích.
sudo docker run --privileged --net=host --ipc=host --ulimit memlock=-1:-1 --ulimit stack=-1:-1 --gpus all --rm -it  nvcr.io/nvidia/pytorch:24.07-py3

## Nếu flash attention chưa có trong môi trường docker, cần cài thủ công
## Tham khảo https://github.com/Dao-AILab/flash-attention để biết hướng dẫn
# pip install flash-attn --no-build-isolation
```

2. Cài đặt từ github
```bash
git clone https://github.com/microsoft/VibeVoice.git
cd VibeVoice/

pip install -e .[streamingtts]
```


## Cách Sử Dụng


### Cách 1: Khởi chạy demo websocket thời gian thực
Lưu ý: NVIDIA T4 / Mac M4 Pro đạt thời gian thực trong thử nghiệm; các thiết bị có khả năng suy luận yếu hơn có thể cần kiểm thử và tối ưu tốc độ thêm.

Do độ trễ mạng, thời gian nghe được phát lại âm thanh có thể vượt quá độ trễ tạo đoạn giọng nói đầu tiên ~300 ms.
```bash
python demo/vibevoice_realtime_demo.py --model_path microsoft/VibeVoice-Realtime-0.5B
```

Mẹo: Thử ngay trên [Colab](https://colab.research.google.com/github/microsoft/VibeVoice/blob/main/demo/vibevoice_realtime_colab.ipynb).

### Cách 2: Suy luận trực tiếp từ file
```bash
# Chúng tôi cung cấp một số script mẫu trong demo/text_examples/ để demo
python demo/realtime_model_inference_from_file.py --model_path microsoft/VibeVoice-Realtime-0.5B --txt_path demo/text_examples/1p_vibevoice.txt --speaker_name Carter
```

### [Tùy chọn] Thêm giọng nói thử nghiệm
Tải xuống các giọng nói thử nghiệm đa ngôn ngữ bổ sung trước khi chạy demo hoặc suy luận từ file.
```bash
bash demo/download_experimental_voices.sh
```

## Rủi Ro và Giới Hạn

Mặc dù đã nỗ lực tối ưu qua nhiều kỹ thuật, mô hình vẫn có thể tạo ra kết quả không mong đợi, thiên lệch hoặc không chính xác. VibeVoice kế thừa mọi thiên lệch, lỗi hoặc thiếu sót từ mô hình nền tảng (cụ thể là Qwen2.5 0.5b trong bản phát hành này).

Nguy cơ Deepfake và Thông Tin Sai Lệch: Giọng nói tổng hợp chất lượng cao có thể bị lạm dụng để tạo nội dung âm thanh giả mạo. Người dùng phải đảm bảo nội dung đáng tin cậy và tuân thủ pháp luật. Thực hành tốt nhất là công khai việc sử dụng AI khi chia sẻ nội dung do AI tạo.

Chỉ tiếng Anh: Bản phiên âm bằng các ngôn ngữ khác ngoài tiếng Anh có thể tạo ra kết quả âm thanh không mong đợi.

Âm Thanh Phi Giọng Nói: Mô hình chỉ tập trung vào tổng hợp giọng nói, không xử lý tiếng ồn nền, nhạc hoặc hiệu ứng âm thanh khác.

Mã nguồn, công thức và ký hiệu đặc biệt: Mô hình hiện không hỗ trợ đọc mã nguồn, công thức toán học hoặc ký hiệu không phổ biến. Vui lòng tiền xử lý văn bản đầu vào để loại bỏ hoặc chuẩn hóa nội dung đó để tránh kết quả không lường trước.

Đầu vào rất ngắn: Khi văn bản đầu vào cực kỳ ngắn (ba từ trở xuống), tính ổn định của mô hình có thể giảm.

Chúng tôi không khuyến nghị sử dụng VibeVoice trong ứng dụng thương mại hoặc thực tế mà không qua kiểm thử và phát triển thêm. Mô hình này chỉ dành cho mục đích nghiên cứu và phát triển. Vui lòng sử dụng có trách nhiệm.
