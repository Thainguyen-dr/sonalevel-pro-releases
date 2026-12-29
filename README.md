<img src="docs/icon.png" width="96" alt="Biểu tượng SonaLevel Pro">

# SonaLevel Pro

**Người sáng lập & tác giả: ĐỖ QUỐC THÁI NGUYÊN** · © 2026 Đỗ Quốc Thái Nguyên. Bảo lưu mọi quyền.

Plug-in miễn phí cho **DaVinci Resolve** trên Mac và Windows: tự kéo đều đoạn to, đoạn nhỏ của tiếng ngay trên timeline.

![Hình minh hoạ sóng tiếng trước và sau khi cân](docs/demo.gif)

*Hình minh hoạ hiệu ứng khi cân.*

- **Một nút bấm:** cân clip đang chọn hoặc cả timeline.
- **Ngay trên track chính:** tiếng đã cân thay đúng chỗ clip cũ và vẫn liên kết với hình. Hoặc chọn đặt lên track mới, clip cũ chỉ bị tắt.
- **Thấy ngay khi cân:** sóng tiếng tự kéo đều trong cửa sổ plug-in, playhead chạy theo clip, clip đã cân hiện lần lượt trên timeline.
- **Hợp giọng nói:** chỉ đo lúc có tiếng nói, giữ mức qua chỗ nghỉ để không kéo tạp âm nền lên.
- **3 mức cân:** Nhẹ, Vừa, Mạnh. **3 độ to:** -14 LUFS (mạng xã hội), -16, -23 (truyền hình).
- **An toàn:** không sửa tệp gốc; tự giữ một bản sao timeline trước khi thay, có nút **Hoàn tác**.
- **Riêng tư:** xử lý ngay trên máy, không gửi âm thanh lên mạng.
- **Tự báo bản mới:** mở plug-in là biết, cập nhật bằng một nút bấm.

*Tên trước đây: VOCALURE PRO. Bộ cài mới tự thay bản cũ.*

## Tải về

Vào **[Releases](https://github.com/Thainguyen-dr/sonalevel-pro-releases/releases/latest)**:

| Máy | Tệp | Cách cài |
|---|---|---|
| **Mac** (Apple M1 trở lên hoặc Intel, macOS 11+) | `SonaLevelPro-mac.pkg` | Mở tệp. macOS sẽ chặn vì bộ cài chưa đăng ký với Apple: vào **Cài đặt hệ thống › Quyền riêng tư & Bảo mật**, kéo xuống bấm **Vẫn mở**. |
| **Windows 10/11** (64-bit) | `SonaLevelPro-Setup.exe` | Chạy tệp. Nếu hiện SmartScreen: **More info › Run anyway**. |

Cài xong, thoát và mở lại DaVinci Resolve. Chọn clip trên timeline rồi vào **Workspace › Scripts › SonaLevel Pro**.

## Cần biết

- Cần DaVinci Resolve tải từ trang Blackmagic Design; không dùng được với bản trên App Store. Làm và thử trên **Resolve Studio 21 cho Mac**. Bản miễn phí không cho plug-in mở cửa sổ riêng nên sẽ hiện bảng chọn đơn giản (chưa thử trực tiếp).
- Bản Windows đã thử bộ xử lý tiếng và bộ cài trên Windows, chưa thử trực tiếp trong DaVinci trên Windows. Gặp lỗi, vui lòng báo ở mục [Issues](https://github.com/Thainguyen-dr/sonalevel-pro-releases/issues).
- Cân trước khi chỉnh volume, fade hay hiệu ứng tiếng: các chỉnh sửa đó không tự chuyển sang clip mới (vẫn còn trong bản sao timeline).
- Bỏ qua clip đã đổi tốc độ, compound clip và tiếng 5.1.

## Tài liệu

[Hướng dẫn](docs/HUONG-DAN.md) · [Có gì mới](docs/CHANGELOG.md) · [Điều khoản](docs/TERMS.md) · [Quyền riêng tư](docs/PRIVACY.md) · [Bản quyền](docs/COPYRIGHT.md) · [Giấy phép](LICENSE)

Kèm [FFmpeg 9.1](https://github.com/FFmpeg/FFmpeg/tree/n9.1) (LGPL 2.1 trở lên). DaVinci Resolve là nhãn hiệu của Blackmagic Design; SonaLevel Pro là sản phẩm độc lập, không liên kết với Blackmagic Design.
