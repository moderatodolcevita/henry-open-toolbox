---
name: drama-dubbing-studio
description: >-
  Sổ tay vận hành thực chiến, kiểm tra GPU GTX 1080 Ti, sao lưu dự phòng an toàn
  và khôi phục giao diện Pro UI cho xưởng lồng tiếng phim drama 6 trạm (Unified Drama Dubbing Studio).
  Dùng skill này khi cần chạy Chặng 1 trên lô 5 tập phim thật, vận hành main_studio.py ở 3 chế độ
  (free / free_power / pro), kiểm tra tải GPU thật bằng nvidia-smi, cài Ollama/F5-TTS,
  sao lưu toàn bộ dự án trước khi sửa lớn, hoặc khôi phục bản giao diện CineMac từ backups/.
---

# Sổ Tay Vận Hành Unified Drama Dubbing Studio

## 1. Quy trình Chặng 1 thực chiến (1 lô 5 tập phim thật)
1. **Chuẩn bị nguồn phim thật (Trạm 0–1)**:
   - Tải 5 tập đầu của 1 bộ phim sạch (dòng Kênh A: Xuyên không + Trùng sinh) bằng `JustDownIt` bỏ thẳng vào `raw_videos/` (`tap_01.mp4` → `tap_05.mp4`), hoặc dán link nguồn sạch vào `danh_sach_link.txt` rồi chạy:
     `.\.venv\Scripts\python.exe tram0_radar_phim.py`
2. **Kiểm tra cấu hình dịch thật & giọng sạch trước khi chạy**:
   - Đảm bảo `config.json` chọn dịch thật (Ollama local `qwen2.5:7b` hoặc mã miễn phí Gemini trong `gemini_api_key`), tránh để rớt về chế độ dịch giả lập (`mock`).
   - Đảm bảo mọi đường dẫn giọng mẫu trong `so_tay_nhan_vat.json` đều tồn tại (hoặc chuyển sang bộ giọng miền Nam sẵn có của `VieNeu-TTS` nếu chưa có file giọng mẫu sạch 5–12 giây).
3. **Chạy dây chuyền 6 trạm với 2 Điểm dừng Đạo diễn**:
   - Chạy phim có sẵn trong `raw_videos/`:
     `.\.venv\Scripts\python.exe main_studio.py --all` (hoặc `--episode tap_01.mp4`)
   - Tải từ `danh_sach_link.txt` rồi chạy trọn gói Trạm 0 → Trạm 5:
     `.\.venv\Scripts\python.exe main_studio.py --download`
   - Ép chọn nhanh mức sức mạnh máy: thêm `--edition free | free_power | pro`.
   - **Điểm dừng 1 (sau Trạm 3)**: Duyệt bản dịch xưng hô & gán giọng theo `04-CAM-NANG-CHAT-LUONG-VA-CHECKLIST.md`.
   - **Điểm dừng 2 (sau Trạm 5)**: Nghe thẩm định thành phẩm 9:16 trong `output_studio/<edition>/...` (100% giọng Việt, 10% giọng gốc, 30% tiếng động, nhạc nền khoảng lặng).

## 2. Các chế độ trong `config.json` & xử lý lỗi GTX 1080 Ti
- `free`: Nhẹ máy (`htdemucs` + Whisper `small` CPU + VieNeu-TTS 2 giọng Nam/Nữ miền Nam).
- `free_power`: Tối đa GTX 1080 Ti Local (`htdemucs_ft` GPU + Whisper `large-v3` GPU `int8` / dự phòng `medium` + Ollama offline `qwen2.5:7b/14b` + F5-TTS local từ `mau_giong_mien_nam.wav` / dự phòng VieNeu-TTS).
- `pro`: Voice Bank 10 giọng miền Nam + Cloud API (Gemini / OpenAI / DeepSeek / Claude) + Cloud TTS 70/30 + khung Google Colab.
- **Kiểm chứng tải GPU thực tế (đo bằng `nvidia-smi`)**:
  `.\.venv\Scripts\python.exe -u gpu_stress_test.py`
  *(Trên Task Manager Windows, đổi biểu đồ `3D` sang `CUDA` hoặc `Compute_0` để xem đúng tải AI).*
- **Lỗi thiếu `cublas64_12.dll` khi chạy Faster-Whisper GPU**: Kiểm tra `.venv` có `nvidia-cublas-cu12`, `nvidia-cudnn-cu12` và đã gọi `nap_thu_vien_cuda_dll()` trước khi nạp `WhisperModel`.
- **Tránh treo tải mạng khi chạy offline**: Đặt `$env:HF_HUB_OFFLINE="1"` nếu mô hình đã có sẵn trong máy.
- **Kích hoạt dịch offline Ollama (Trạm 3)**: Cài Ollama rồi chạy `ollama pull qwen2.5:7b` (hoặc `14b`). Code tự đặt `keep_alive=0` ở đợt cuối để trả lại VRAM trước Trạm 4.
- **Kích hoạt nhân bản giọng F5-TTS (Trạm 4)**: Cài `.\.venv\Scripts\pip.exe install f5-tts` và đặt file giọng miền Nam sạch (5–12 giây, không tạp âm) tại `mau_giong_mien_nam.wav`.

## 3. Quy trình sao lưu an toàn & Khôi phục giao diện Pro UI
- **Tạo mốc sao lưu mới trước khi sửa lớn**:
  1. Tạo thư mục `backups/<YYYY-MM-DD>_<Ten_Mo_Ta>/`, sao chép toàn bộ mã nguồn, cấu hình, tài liệu, `.streamlit/`, `.agents/`, `.archify/`, `core/`, `tests/`, `bgm/` — **bỏ qua `.venv/` (~8.35 GB), `__pycache__/`, `backups/`, và các thư mục video lớn**.
  2. Xuất danh sách gói Python: `.\.venv\Scripts\python.exe -m pip freeze > requirements_snapshot.txt`.
  3. Viết `GHI-CHU-BAN-SAO-LUU.md` (giải thích từng file + cách mở lại) và cập nhật `backups/README-KHO-DU-PHONG.md`.
  4. Nén thành 1 file `.zip` bằng Python `zipfile` (tránh `Compress-Archive` hay bỏ sót file ẩn bắt đầu bằng dấu `.`).
  5. Kiểm chứng đối chiếu SHA-256 giữa file gốc và file sao lưu + chạy `zf.testzip()` xác nhận file nén không lỗi.
- **Khôi phục / bật lại bản giao diện CineMac Pro UI khi sang Chặng 2**:
  - Lấy lại `app.py`, `.streamlit/config.toml`, `core/studio_service.py`, `tests/test_streamlit_ui.py` từ `backups/2026-12-13_Du_Phong_Giao_Dien_CineMac_ProUI/`.
  - Chạy kiểm thử tự động: `.\.venv\Scripts\python.exe -m unittest discover -s tests -p "test_*.py" -v`
  - Mở Web UI trên trình duyệt: `.\.venv\Scripts\python.exe -m streamlit run app.py --server.port 8501 --server.address localhost`
