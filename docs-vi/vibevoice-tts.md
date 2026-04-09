# VibeVoice-TTS

[![Hugging Face](https://img.shields.io/badge/HuggingFace-Collection-orange?logo=huggingface)](https://huggingface.co/microsoft/VibeVoice-1.5B)
[![Báo Cáo Kỹ Thuật](https://img.shields.io/badge/Technical-Report-red?logo=arxiv)](https://arxiv.org/pdf/2508.19205)

**VibeVoice-TTS** là mô hình chuyển văn bản thành giọng nói **dạng dài**, **đa người nói**, được thiết kế để tạo **âm thanh hội thoại biểu cảm** như podcast từ văn bản. Nó có thể tổng hợp giọng nói dài tới **90 phút** với tối đa **4 người nói riêng biệt**, vượt qua giới hạn 1-2 người nói điển hình của nhiều mô hình trước đó.


**Mô hình:** [VibeVoice-1.5B](https://huggingface.co/microsoft/VibeVoice-1.5B)<br>
**Báo cáo:** [Báo Cáo Kỹ Thuật](https://arxiv.org/pdf/2508.19205)<br>


<div align="center">

| Mô hình | Độ Dài Ngữ Cảnh | Độ Dài Tạo | Trọng Số |
|---------|-----------------|------------|----------|
| VibeVoice-1.5B | 64K | ~90 phút | [HF link](https://huggingface.co/microsoft/VibeVoice-1.5B) |
| VibeVoice-Large | 32K | ~45 phút | Đã tắt |

</div>

## 🔥 Tính Năng Chính

- **⏱️ Tạo Dạng Dài 90 phút**:
  Tổng hợp giọng nói hội thoại/đơn người nói lên tới **90 phút** trong một lần, duy trì sự nhất quán người nói và mạch lạc ngữ nghĩa xuyên suốt.

- **👥 Hỗ Trợ Đa Người Nói**:
  Hỗ trợ tới **4 người nói riêng biệt** trong một cuộc hội thoại, với luân phiên nói tự nhiên và nhất quán người nói qua các đoạn đối thoại dài.

- **🎭 Giọng Nói Biểu Cảm**:
  Tạo giọng nói tự nhiên, biểu cảm, nắm bắt được động thái hội thoại và sắc thái cảm xúc.

- **🌐 Hỗ Trợ Đa Ngôn Ngữ**:
  Hỗ trợ tiếng Anh, tiếng Trung và các ngôn ngữ khác.

## 🏗️ Kiến Trúc Mô Hình

VibeVoice-TTS sử dụng framework [next-token diffusion](https://arxiv.org/pdf/2508.19205) kết hợp:

- **Mô Hình Ngôn Ngữ Lớn (LLM)**: Dựa trên Qwen2.5, hiểu ngữ cảnh văn bản và luồng hội thoại
- **Bộ Mã Hóa Giọng Nói Liên Tục**: Acoustic và Semantic tokenizer hoạt động ở tốc độ khung hình siêu thấp **7.5 Hz**, giữ nguyên chất lượng âm thanh hiệu quả trong khi tăng hiệu suất tính toán
- **Diffusion Head**: Tạo chi tiết âm thanh chất lượng cao thông qua tạo sinh dựa trên diffusion

<div align="center">
  <img src="../Figures/VibeVoice.jpg" alt="Tổng quan VibeVoice" width="80%">
</div>


## Cài Đặt và Sử Dụng
Đã tắt do bị lạm dụng phổ biến.

## Kết Quả

Mô hình đạt hiệu suất hàng đầu trong các tác vụ tạo giọng nói dạng dài đa người nói. Để biết kết quả đánh giá chi tiết, vui lòng tham khảo [bài báo](https://arxiv.org/pdf/2508.19205).

<div align="center">
  <img src="../Figures/VibeVoice-TTS-results.jpg" alt="Kết quả VibeVoice" width="80%">
</div>


## 🚨 Mẹo Sử Dụng
Chúng tôi nhận thấy người dùng có thể gặp tình trạng không ổn định khi tổng hợp giọng nói tiếng Trung. Chúng tôi khuyến nghị:

- Sử dụng dấu câu tiếng Anh ngay cả cho văn bản tiếng Trung, tốt nhất chỉ dùng dấu phẩy và dấu chấm.
- Sử dụng biến thể mô hình Large, ổn định hơn đáng kể.
- Nếu thấy giọng nói được tạo ra nói quá nhanh, hãy thử chia văn bản thành nhiều lượt nói với cùng nhãn người nói.


## Câu Hỏi Thường Gặp

#### Q1: Đây có phải mô hình được huấn luyện trước không?
**A:** Đúng, đây là mô hình được huấn luyện trước mà không có bất kỳ hậu huấn luyện hay tối ưu hóa cụ thể cho benchmark nào. Theo một cách nào đó, điều này khiến VibeVoice rất linh hoạt và thú vị khi sử dụng.

#### Q2: Kích hoạt ngẫu nhiên Âm thanh / Nhạc / BGM.
**A:** Như bạn có thể thấy từ trang demo, nhạc nền hoặc âm thanh là tự phát. Điều này có nghĩa là chúng tôi không thể trực tiếp kiểm soát chúng có được tạo ra hay không. Mô hình nhận biết nội dung, và những âm thanh này được kích hoạt dựa trên văn bản đầu vào và voice prompt được chọn.

Một số điều chúng tôi nhận thấy:
* Nếu voice prompt bạn sử dụng có nhạc nền, giọng nói được tạo có khả năng cao cũng có BGM.
* Nếu voice prompt sạch (không BGM), nhưng văn bản đầu vào chứa các từ giới thiệu như "Welcome to," "Hello," hoặc "However," nhạc nền vẫn có thể xuất hiện.
* Trong các trường hợp khác, mô hình Large ổn định hơn và có xác suất thấp hơn tạo BGM không mong đợi.

Thực tế, chúng tôi cố tình không khử nhiễu dữ liệu huấn luyện vì nghĩ đây là tính năng thú vị khi BGM xuất hiện đúng thời điểm. Có thể xem đây như một "trứng phục sinh" nhỏ.

#### Q3: Chuẩn hóa văn bản?
**A:** Chúng tôi không thực hiện bất kỳ chuẩn hóa văn bản nào trong quá trình huấn luyện hoặc suy luận. Triết lý của chúng tôi là mô hình ngôn ngữ lớn nên có thể tự xử lý đầu vào phức tạp. Tuy nhiên, do bản chất dữ liệu huấn luyện, bạn vẫn có thể gặp một số trường hợp đặc biệt.

#### Q4: Khả năng Hát.
**A:** Dữ liệu huấn luyện **không chứa bất kỳ dữ liệu âm nhạc nào**. Khả năng hát là khả năng nổi lên tự nhiên (emergent capability) của mô hình (vì thế nó có thể hát sai tông). Mô hình Large có khả năng thể hiện điều này hơn 1.5B.

#### Q5: Một số lỗi phát âm tiếng Trung.
**A:** Lượng dữ liệu tiếng Trung trong tập huấn luyện ít hơn đáng kể so với tiếng Anh. Ngoài ra, một số ký tự đặc biệt (như dấu ngoặc kép tiếng Trung) đôi khi gây ra vấn đề phát âm.

#### Q6: Tính không ổn định của chuyển giao xuyên ngôn ngữ.
**A:** Mô hình thể hiện khả năng chuyển giao xuyên ngôn ngữ mạnh mẽ, bao gồm bảo tồn giọng điệu, nhưng hiệu suất có thể không ổn định. Đây là khả năng nổi lên tự nhiên mà chúng tôi chưa tối ưu cụ thể. Có thể đạt kết quả khả quan hơn thông qua lấy mẫu nhiều lần.

## Rủi Ro và Giới Hạn

Mặc dù đã nỗ lực tối ưu qua nhiều kỹ thuật, mô hình vẫn có thể tạo ra kết quả không mong đợi, thiên lệch hoặc không chính xác. VibeVoice kế thừa mọi thiên lệch, lỗi hoặc thiếu sót từ mô hình nền tảng (cụ thể là Qwen2.5 1.5b). Nguy cơ Deepfake và Thông Tin Sai Lệch: Giọng nói tổng hợp chất lượng cao có thể bị lạm dụng để tạo nội dung âm thanh giả mạo. Người dùng phải đảm bảo nội dung đáng tin cậy và tuân thủ pháp luật.

Chỉ tiếng Anh và tiếng Trung: Bản phiên âm bằng các ngôn ngữ khác có thể tạo ra kết quả âm thanh không mong đợi.

Âm Thanh Phi Giọng Nói: Mô hình chỉ tập trung vào tổng hợp giọng nói, không xử lý tiếng ồn nền, nhạc hoặc hiệu ứng âm thanh khác.

Giọng Nói Chồng Chéo: Mô hình hiện tại không mô hình hóa hoặc tạo rõ ràng các đoạn giọng nói chồng chéo trong hội thoại.

Chúng tôi không khuyến nghị sử dụng VibeVoice trong ứng dụng thương mại hoặc thực tế mà không qua kiểm thử và phát triển thêm. Mô hình này chỉ dành cho mục đích nghiên cứu và phát triển. Vui lòng sử dụng có trách nhiệm.
