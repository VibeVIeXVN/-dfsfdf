VIBE CLIENT (Fabric 1.21.11) - giai đoạn 1

UI: nhấn Right Shift để mở ClickGUI (3 panel: Combat / Visual / Movement, bấm để bật/tắt).
Mod này là Fabric mod: chỉ nạp được khi đã cài Fabric Loader + Fabric API (thiếu là game báo lỗi và không chạy).

Phím mặc định: R=KillAura, G=Fly, V=Speed, B=Fullbright, H=PlayerESP, J=OreFinder
(đổi trong Options > Controls)

CÁCH BUILD
1. Cài JDK 21.
2. Vào https://fabricmc.net/develop , chọn 1.21.11, copy đúng số phiên bản
   (yarn, loader, fabric api, loom) vào gradle.properties / build.gradle.
3. Cách dễ nhất: tải "template mod" từ trang đó (có sẵn gradlew), rồi chép thư mục
   src/ và các file cấu hình của project này đè vào.
4. Chạy:  ./gradlew build   (Windows: gradlew.bat build)
5. File jar nằm ở build/libs/vibeclient-1.0.0.jar -> bỏ vào thư mục mods
   (cần Fabric Loader + Fabric API cho 1.21.11).

Chỉ dùng ở singleplayer hoặc server cho phép; server công cộng thường ban.


--- GIAI ĐOẠN 2: XE + DAO + CASE ---
Lệnh (singleplayer / server có mod):
  /vibe case [n]   nhận case dao
  /vibe car        nhận ô tô đen
  /vibe bike       nhận xe motor đen
Dùng xe: chuột phải xuống đất để đặt xe, chuột phải vào xe để lên. W/S ga-lùi, A/D rẽ, Shift xuống xe.
          Đập xe để thu hồi.
Case: chuột phải khi cầm case -> màn hình quay -> dao vào túi đồ. Cầm dao trên tay = đang equip.
Mod này cần cài ở CẢ client và server (vì có item và entity mới).


--- GIAI ĐOẠN 3: EMOTE ---
Nhấn dấu chấm (.) để mở menu emote: Lộn nhào / Nhảy nhót / Hút thuốc / Xem điện thoại.
Camera tự chuyển sang góc nhìn thứ ba khi diễn emote. Nhấn W/A/S/D/Space/Shift để dừng.
Emote hiện chỉ hiển thị trên máy của bạn (chưa đồng bộ cho người chơi khác).
Chỉnh tư thế: file emote/Emotes.java. Chỉnh cách cầm đạo cụ: mục "display" trong models/item/phone_*.json, cigarette*.json...
Nếu game báo lỗi Mixin khi khởi động, gửi log để chỉnh lại chữ ký hàm cho đúng bản 1.21.11.


--- RA FILE .JAR ---
Cách 1 (máy bạn): cài JDK 21 + Gradle, rồi chạy build.bat (Windows) hoặc ./build.sh (Linux/Mac).
Cách 2 (không cần cài gì): đưa thư mục này lên một repo GitHub, vào tab Actions -> "Build mod jar"
  -> tải artifact "vibeclient-jar".
Kết quả: build/libs/vibeclient-1.0.0.jar  -> bỏ vào thư mục .minecraft/mods
(cần Fabric Loader + Fabric API cho 1.21.11; file *-sources.jar không dùng để chơi).
