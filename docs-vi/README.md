<div align="center">

## 🎙️ VibeVoice: AI Giọng Nói Tiên Phong Mã Nguồn Mở
### 🚀 Tối ưu cho Apple Silicon cao cấp (Đã thử nghiệm trên M2 Ultra 192GB)
[![Trang Dự Án](https://img.shields.io/badge/Project-Page-blue?logo=githubpages)](https://microsoft.github.io/VibeVoice)
[![Hugging Face](https://img.shields.io/badge/HuggingFace-Collection-orange?logo=huggingface)](https://huggingface.co/collections/microsoft/vibevoice-68a2ef24a875c44be47b034f)
[![Báo Cáo TTS](https://img.shields.io/badge/TTS-Report-red?logo=arxiv)](https://openreview.net/pdf?id=FihSkzyxdv)
[![Báo Cáo ASR](https://img.shields.io/badge/ASR-Report-yellow?logo=arxiv)](https://arxiv.org/pdf/2601.18184)
[![Colab](https://img.shields.io/badge/StreamingTTS-Colab-green?logo=googlecolab)](https://colab.research.google.com/github/microsoft/VibeVoice/blob/main/demo/VibeVoice_colab.ipynb)
[![ASR Playground](https://img.shields.io/badge/ASR-Playground-6F42C1?logo=gradio)](https://aka.ms/vibevoice-asr)

</div>


## Tổng Quan

VibeVoice là **bộ mô hình AI giọng nói tiên phong mã nguồn mở**, bao gồm cả mô hình Chuyển Văn Bản Thành Giọng Nói (TTS) và Nhận Dạng Giọng Nói Tự Động (ASR).

Đổi mới cốt lõi của VibeVoice là sử dụng bộ mã hóa giọng nói liên tục (Acoustic và Semantic) hoạt động ở tốc độ khung hình siêu thấp **7.5 Hz**. Các bộ mã hóa này giữ nguyên chất lượng âm thanh trong khi tăng đáng kể hiệu suất tính toán khi xử lý chuỗi dài. VibeVoice sử dụng framework [next-token diffusion](https://arxiv.org/abs/2412.08635), tận dụng Mô Hình Ngôn Ngữ Lớn (LLM) để hiểu ngữ cảnh văn bản và luồng hội thoại, cùng một diffusion head để tạo chi tiết âm thanh chất lượng cao.

Để biết thêm thông tin, demo và ví dụ, vui lòng truy cập [Trang Dự Án](https://microsoft.github.io/VibeVoice).


<div align="center">

| Mô hình | Trọng số | Thử nhanh |
|---------|----------|-----------|
| VibeVoice-ASR-7B | [HF Link](https://huggingface.co/microsoft/VibeVoice-ASR) | [Playground](https://aka.ms/vibevoice-asr) |
| VibeVoice-TTS-1.5B | [HF Link](https://huggingface.co/microsoft/VibeVoice-1.5B) | Đã tắt |
| VibeVoice-Realtime-0.5B | [HF Link](https://huggingface.co/microsoft/VibeVoice-Realtime-0.5B) | [Colab](https://colab.research.google.com/github/microsoft/VibeVoice/blob/main/demo/vibevoice_realtime_colab.ipynb) |

</div>

## Các Mô Hình

### 1. 📖 [VibeVoice-ASR](vibevoice-asr.md) - Nhận Dạng Giọng Nói Dạng Dài

**VibeVoice-ASR** là mô hình chuyển giọng nói thành văn bản thống nhất, được thiết kế để xử lý **âm thanh dài tới 60 phút** trong một lần chạy, tạo bản phiên âm có cấu trúc gồm **Ai (Người nói), Khi nào (Thời gian), Nội dung gì**, với hỗ trợ **Từ khóa Tùy chỉnh**.

- **🕒 Xử lý 60 phút trong Một Lần**:
  Không giống các mô hình ASR thông thường cắt âm thanh thành đoạn ngắn (thường mất ngữ cảnh tổng thể), VibeVoice ASR chấp nhận tới **60 phút** âm thanh liên tục trong độ dài 64K token. Điều này đảm bảo theo dõi người nói nhất quán và sự mạch lạc ngữ nghĩa trong suốt cả giờ.

- **👤 Từ Khóa Tùy Chỉnh**:
  Người dùng có thể cung cấp từ khóa tùy chỉnh (ví dụ: tên riêng, thuật ngữ chuyên ngành, hoặc thông tin nền) để hướng dẫn quá trình nhận dạng, cải thiện đáng kể độ chính xác trên nội dung chuyên ngành.

- **📝 Phiên Âm Phong Phú (Ai, Khi nào, Nội dung gì)**:
  Mô hình đồng thời thực hiện ASR, phân biệt người nói và đánh dấu thời gian, tạo đầu ra có cấu trúc cho biết *ai* nói *gì* và *khi nào*.

[📖 Tài liệu](vibevoice-asr.md) | [🤗 Hugging Face](https://huggingface.co/microsoft/VibeVoice-ASR) | [🎮 Playground](https://aka.ms/vibevoice-asr) | [🛠️ Tinh chỉnh](finetuning-asr.md) | [📊 Bài báo](../docs/VibeVoice-ASR-Report.pdf)


### 2. 🎙️ [VibeVoice-TTS](vibevoice-tts.md) - TTS Dạng Dài Đa Người Nói

**Phù hợp nhất cho**: Âm thanh hội thoại dạng dài, podcast, đối thoại đa người nói

- **⏱️ Tạo Dạng Dài 90 phút**:
  Tổng hợp giọng nói hội thoại/đơn người nói lên tới **90 phút** trong một lần, duy trì sự nhất quán người nói và mạch lạc ngữ nghĩa xuyên suốt.

- **👥 Hỗ Trợ Đa Người Nói**:
  Hỗ trợ tới **4 người nói riêng biệt** trong một cuộc hội thoại, với luân phiên nói tự nhiên và sự nhất quán người nói qua các đoạn đối thoại dài.

- **🎭 Giọng Nói Biểu Cảm**:
  Tạo giọng nói tự nhiên, biểu cảm, nắm bắt được động thái hội thoại và sắc thái cảm xúc.

- **🌐 Hỗ Trợ Đa Ngôn Ngữ**:
  Hỗ trợ tiếng Anh, tiếng Trung và các ngôn ngữ khác.

[📖 Tài liệu](vibevoice-tts.md) | [🤗 Hugging Face](https://huggingface.co/microsoft/VibeVoice-1.5B) | [📊 Bài báo](https://arxiv.org/pdf/2508.19205)


### 3. ⚡ [VibeVoice-Streaming](vibevoice-realtime-0.5b.md) - TTS Streaming Thời Gian Thực

VibeVoice-Realtime là mô hình chuyển văn bản thành giọng nói **thời gian thực nhẹ**, hỗ trợ **đầu vào văn bản streaming** và **tạo giọng nói dạng dài ổn định**.

- Kích thước tham số: 0.5B (thân thiện triển khai)
- TTS thời gian thực (~300 mili giây độ trễ âm thanh đầu tiên)
- Đầu vào văn bản streaming
- Tạo giọng nói dạng dài ổn định (~10 phút)

[📖 Tài liệu](vibevoice-realtime-0.5b.md) | [🤗 Hugging Face](https://huggingface.co/microsoft/VibeVoice-Realtime-0.5B) | [🚀 Colab](https://colab.research.google.com/github/microsoft/VibeVoice/blob/main/demo/vibevoice_realtime_colab.ipynb)


## Đóng Góp

Vui lòng xem [CONTRIBUTING.md](CONTRIBUTING.md) để biết hướng dẫn đóng góp chi tiết.


## ⚠️ Rủi Ro và Giới Hạn

Mặc dù đã nỗ lực tối ưu qua nhiều kỹ thuật, mô hình vẫn có thể tạo ra kết quả không mong đợi, thiên lệch hoặc không chính xác. VibeVoice kế thừa mọi thiên lệch, lỗi hoặc thiếu sót từ mô hình nền tảng (cụ thể là Qwen2.5 1.5b trong bản phát hành này).

**Nguy cơ Deepfake và Thông Tin Sai Lệch**: Giọng nói tổng hợp chất lượng cao có thể bị lạm dụng để tạo nội dung âm thanh giả mạo cho mạo danh, lừa đảo hoặc phát tán thông tin sai lệch. Người dùng phải đảm bảo bản phiên âm đáng tin cậy, kiểm tra tính chính xác nội dung và tránh sử dụng nội dung được tạo ra theo cách gây nhầm lẫn. Người dùng được kỳ vọng sử dụng nội dung được tạo ra và triển khai mô hình một cách hợp pháp, tuân thủ đầy đủ mọi luật pháp và quy định hiện hành tại các khu vực pháp lý liên quan. Thực hành tốt nhất là công khai việc sử dụng AI khi chia sẻ nội dung do AI tạo ra.

Chúng tôi không khuyến nghị sử dụng VibeVoice trong ứng dụng thương mại hoặc thực tế mà không qua kiểm thử và phát triển thêm. Mô hình này chỉ dành cho mục đích nghiên cứu và phát triển. Vui lòng sử dụng có trách nhiệm.
