# VibeVoice-ASR

[![Hugging Face](https://img.shields.io/badge/HuggingFace-Collection-orange?logo=huggingface)](https://huggingface.co/microsoft/VibeVoice-ASR)
[![Playground Trực Tiếp](https://img.shields.io/badge/Live-Playground-green?logo=gradio)](https://aka.ms/vibevoice-asr)

**VibeVoice-ASR** là mô hình chuyển giọng nói thành văn bản thống nhất, được thiết kế để xử lý **âm thanh dài tới 60 phút** trong một lần chạy, tạo bản phiên âm có cấu trúc gồm **Ai (Người nói), Khi nào (Thời gian), Nội dung gì**, với hỗ trợ **Từ Khóa Tùy Chỉnh** và hơn **50 ngôn ngữ**.

**Mô hình:** [VibeVoice-ASR-7B](https://huggingface.co/microsoft/VibeVoice-ASR)<br>
**Demo:** [VibeVoice-ASR-Demo](https://aka.ms/vibevoice-asr)<br>
**Báo cáo:** [VibeVoice-ASR-Report](https://arxiv.org/pdf/2601.18184)<br>
**Tinh chỉnh:** [Hướng dẫn tinh chỉnh](finetuning-asr.md)<br>
**vLLM:** [vLLM-asr](vibevoice-vllm-asr.md)<br>


## 🔥 Tính Năng Chính

- **🕒 Xử Lý 60 Phút Trong Một Lần**:
  Không giống các mô hình ASR thông thường cắt âm thanh thành đoạn ngắn (thường mất ngữ cảnh tổng thể), VibeVoice ASR chấp nhận tới **60 phút** âm thanh liên tục trong độ dài 64K token. Điều này đảm bảo theo dõi người nói nhất quán và mạch lạc ngữ nghĩa xuyên suốt.

- **👤 Từ Khóa Tùy Chỉnh**:
  Người dùng có thể cung cấp từ khóa tùy chỉnh (ví dụ: tên riêng, thuật ngữ chuyên ngành, hoặc thông tin nền) để hướng dẫn quá trình nhận dạng, cải thiện đáng kể độ chính xác trên nội dung chuyên ngành.

- **📝 Phiên Âm Phong Phú (Ai, Khi nào, Nội dung gì)**:
  Mô hình đồng thời thực hiện ASR, phân biệt người nói và đánh dấu thời gian, tạo đầu ra có cấu trúc cho biết *ai* nói *gì* và *khi nào*.

- **🌍 Hỗ Trợ Đa Ngôn Ngữ & Chuyển Mã**:
  Hỗ trợ hơn 50 ngôn ngữ, không cần cài đặt ngôn ngữ tường minh, và xử lý tự nhiên việc chuyển mã (code-switching) trong và giữa các phát ngôn. Phân bố ngôn ngữ có thể tra cứu [tại đây](#phân-bố-ngôn-ngữ).


## 🏗️ Kiến Trúc Mô Hình

<p align="center">
  <img src="../Figures/VibeVoice_ASR_archi.png" alt="Kiến trúc VibeVoice ASR" width="80%">
</p>

## Cài Đặt
Chúng tôi khuyến nghị sử dụng NVIDIA Deep Learning Container để quản lý môi trường CUDA.

1. Khởi chạy docker
```bash
# NVIDIA PyTorch Container 24.07 ~ 25.12 đã được xác nhận.
# Các phiên bản trước đó cũng tương thích.
sudo docker run --privileged --net=host --ipc=host --ulimit memlock=-1:-1 --ulimit stack=-1:-1 --gpus all --rm -it  nvcr.io/nvidia/pytorch:25.12-py3

## Nếu flash attention chưa có trong môi trường docker, cần cài thủ công
## Tham khảo https://github.com/Dao-AILab/flash-attention để biết hướng dẫn cài đặt
# pip install flash-attn --no-build-isolation
```

2. Cài đặt từ github
```bash
git clone https://github.com/microsoft/VibeVoice.git
cd VibeVoice

pip install -e .
```

## Cách Sử Dụng

### Cách 1: Khởi chạy demo Gradio
```bash
apt update && apt install ffmpeg -y # cho demo

python demo/vibevoice_asr_gradio_demo.py --model_path microsoft/VibeVoice-ASR --share
```

### Cách 2: Suy luận trực tiếp từ file
```bash
python demo/vibevoice_asr_inference_from_file.py --model_path microsoft/VibeVoice-ASR --audio_files [thêm đường dẫn audio tại đây]
```


## Tinh Chỉnh
Hỗ trợ tinh chỉnh LoRA (Low-Rank Adaptation). Xem [Hướng Dẫn Tinh Chỉnh](finetuning-asr.md) để biết chi tiết.


## Kết Quả

### Đa Ngôn Ngữ
| Bộ dữ liệu | Ngôn ngữ | DER | cpWER | tcpWER | WER |
|-------------|----------|-----|-------|--------|-----|
| MLC-Challenge | Tiếng Anh | 4.28 | 11.48 | 13.02 | 7.99 |
| MLC-Challenge | Tiếng Pháp | 3.80 | 18.80 | 19.64 | 15.21 |
| MLC-Challenge | Tiếng Đức | 1.04 | 17.10 | 17.26 | 16.30 |
| MLC-Challenge | Tiếng Ý | 2.08 | 15.76 | 15.91 | 13.91 |
| MLC-Challenge | Tiếng Nhật | 0.82 | 15.33 | 15.41 | 14.69 |
| MLC-Challenge | Tiếng Hàn | 4.52 | 15.35 | 16.07 | 9.65 |
| MLC-Challenge | Tiếng Bồ Đào Nha | 7.98 | 29.91 | 31.65 | 21.54 |
| MLC-Challenge | Tiếng Nga | 0.90 | 12.94 | 12.98 | 12.40 |
| MLC-Challenge | Tiếng Tây Ban Nha | 2.67 | 10.51 | 11.71 | 8.04 |
| MLC-Challenge | Tiếng Thái | 4.09 | 14.91 | 15.57 | 13.61 |
| MLC-Challenge | Tiếng Việt | 0.16 | 14.57 | 14.57 | 14.43 |

---

| Bộ dữ liệu | Ngôn ngữ | DER | cpWER | tcpWER | WER |
|-------------|----------|-----|-------|--------|-----|
| AISHELL-4 | Tiếng Trung | 6.77 | 24.99 | 25.35 | 21.40 |
| AMI-IHM | Tiếng Anh | 11.92 | 20.41 | 20.82 | 18.81 |
| AMI-SDM | Tiếng Anh | 13.43 | 28.82 | 29.80 | 24.65 |
| AliMeeting | Tiếng Trung | 10.92 | 29.33 | 29.51 | 27.40 |
| MLC-Challenge | Trung bình | 3.42 | 14.81 | 15.66 | 12.07 |


## Phân Bố Ngôn Ngữ
<p align="center">
  <img src="../Figures/language_distribution_horizontal.png" alt="Phân bố ngôn ngữ" width="80%">
</p>

## 📄 Giấy Phép

Dự án này được cấp phép theo [Giấy Phép MIT](../LICENSE).
