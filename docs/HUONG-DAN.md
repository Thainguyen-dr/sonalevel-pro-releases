# SonaLevel Pro — Hướng dẫn

1. Mở timeline trong DaVinci Resolve, bấm chọn clip cần cân (chọn hình hay tiếng đều được).
2. Vào **Workspace › Scripts › SonaLevel Pro**.
3. Chọn mức cân và độ to, bấm **CÂN ÂM LƯỢNG**.

**Đặt tiếng ở đâu**

- **Ngay trên track chính** (mặc định): tiếng đã cân, màu vàng, thay đúng chỗ clip cũ và vẫn liên kết với hình. Trước khi thay, plug-in tự giữ một bản sao timeline tên `… truoc khi can …`, còn nguyên fade, volume và hiệu ứng.
- **Track mới**: tiếng đã cân nằm ở track `SONALEVEL A…`, clip cũ chỉ bị tắt.

Bấm **Hoàn tác** để trả lại tiếng gốc. Ở chế độ track chính, tiếng gốc trả lại không kèm fade, volume, hiệu ứng cũ; muốn lấy lại thì mở bản sao timeline.

**Hiệu ứng.** Khi cân, sóng tiếng trong cửa sổ chuyển từ xám sang vàng và tự đều lại, playhead chạy theo clip, clip đã cân hiện lần lượt trên timeline. Bỏ dấu tích «Hiệu ứng» nếu muốn chạy nhanh nhất. Đừng thao tác trong DaVinci khi đang cân.

| Mức | Dùng khi |
|---|---|
| Nhẹ | Muốn giữ to nhỏ tự nhiên, tiếng không khí, nhạc |
| Vừa | Giọng nói, phỏng vấn, lời thề (nên dùng) |
| Mạnh | Cần đều gần như phẳng, clip mạng xã hội |

**Lưu ý**

- Nên cân trước khi chỉnh volume, fade, EQ hay hiệu ứng trên clip và trên track: các chỉnh sửa đó không tự chuyển sang clip mới. Riêng Voice Isolation của clip được chép sang.
- Clip đã đổi tốc độ, compound clip, tiếng 5.1 và tiếng ghép từ tệp khác được bỏ qua và báo tên.
- Ở chế độ «Track mới», clip mới không liên kết với hình. Muốn cắt, dời cùng hình thì chọn cả hai rồi bấm **Link Clips**.
- Đừng xoá thư mục `SonaLevel Pro` trong Movies (Mac) hoặc Videos (Windows) khi project còn dùng.

**Bản mới.** Mở plug-in mà có bản mới thì bảng thông báo hiện ra. Bấm **Cập nhật ngay** để tự tải và cài, rồi mở lại plug-in. Bấm **Để sau** thì bản đó không tự hiện bảng nữa, vẫn cập nhật được bằng nút «Cập nhật lên …». Tắt thông báo: bỏ dấu tích «Báo cho tôi khi có bản mới».

**Gỡ cài đặt.** Windows: Settings › Apps. Mac: xoá `~/Library/Application Support/SonaLevel Pro` và tệp `SonaLevel Pro.lua` trong `~/Library/Application Support/Blackmagic Design/DaVinci Resolve/Fusion/Scripts/Utility`.
