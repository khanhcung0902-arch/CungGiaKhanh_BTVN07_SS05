SELECT * FROM sakila.payment;
select customer_id,amount,payment_date
from sakila.payment
order by payment_date > '2005-08-01' desc;
select payment_id,customer_id,staff_id,amount from sakila.payment
order by amount = '0.00' or  staff_id = '1' and amount > '10' asc;
/* 
1. nhóm khách hàng chi nhiều tiền này rất quan trọng đối với công ty
việc sắp xếp theo thứ tự giảm dần giúp biết được số lượng chi tiêu của từng
khách hàng từ lớn nhất đến nhỏ nhất nhằm kiểm soát các đối tượng quan trọng
của công ty
2. Các giao dịch có amount = 0.00 có thể xuất phát từ chương trình khuyến mãi
sản phẩm dùng thử, giao dịch test hoặc lỗi hệ thống/nhập liệu. Mặc dù không phải
lúc nào cũng bất thường, chúng vẫn có khả năng gây thất thoát hoặc làm sai lệch
dữ liệu bán hàng. Vì vậy, quản lý cửa hàng cần theo dõi các giao dịch này để đảm
bảo tính chính xác của doanh thu và phát hiện sớm rủi ro hoặc lỗi vận hành.
3. Nhân viên staff_id = 1 xử lý các giao dịch có giá trị rất cao có thể là dấu
hiệu tốt, nhưng không đủ để kết luận về hiệu suất. Điều này có thể phản ánh năng
lực tốt, nhưng cũng có thể do phân công ca làm, vị trí quầy, khách hàng may mắn,
hoặc thậm chí dữ liệu chưa đầy đủ.
Để đánh giá chắc chắn hơn, cần thêm các thông tin như:
Số lượng giao dịch nhân viên thực hiện (không chỉ giá trị cao).
Giá trị trung bình mỗi giao dịch so với các nhân viên khác.
Loại giao dịch (bán hàng thật, hoàn trả, hay giao dịch bất thường).
Thời gian làm việc/ca làm (có làm nhiều hơn người khác?).
Hiệu suất tổng thể: tốc độ phục vụ, tỉ lệ sai sót, phản hồi khách hàng.