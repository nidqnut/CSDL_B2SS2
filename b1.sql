-- Phân tích logic :

-- Vấn đề sai lệch tiền bạc bắt nguồn từ việc cột Price chỉ lưu trữ 2 chữ số thập phân (scale = 2). 
-- Trong thương mại điện tử, các phép tính như thuế VAT hoặc chiết khấu phần trăm thường tạo ra các số lẻ siêu nhỏ; việc ép kiểu làm tròn quá sớm ở mỗi đơn hàng đã gây ra hiệu ứng "tích tiểu thành đại", dẫn đến thất thoát hàng triệu đồng vào cuối tháng. Hệ thống cần lưu trữ với độ chính xác cao hơn mức hiển thị (thường là 4 chữ số thập phân) để bảo toàn giá trị khi tính toán.

-- Về tình trạng lãng phí tài nguyên, lỗi nằm ở việc lạm dụng kiểu dữ liệu TEXT cho cột Description và cấp phát VARCHAR(255) quá rộng cho tên sản phẩm. Kiểu TEXT buộc máy chủ phải lưu trữ dữ liệu ở vùng nhớ riêng biệt (off-page storage) thay vì lưu trực tiếp cùng hàng dữ liệu, gây tốn tài nguyên I/O và làm đầy bộ nhớ đệm nhanh chóng dù nội dung thực tế rất ngắn.
--  Ngoài ra, việc cột ID thiếu thuộc tính tự động tăng (AUTO_INCREMENT) cũng tạo ra rủi ro về xung đột dữ liệu và làm giảm hiệu suất xử lý khi hệ thống có nhiều giao dịch cùng lúc.


use bt;
create table products (
	id int primary key auto_increment,
    productName varchar(80) not null,
    price decimal (18,4) default 0,
    description varchar(2000),
    created_at timestamp default current_timestamp
);