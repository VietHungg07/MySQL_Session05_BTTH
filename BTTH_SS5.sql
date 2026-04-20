/*
1. bản vẽ logic (mổ xẻ bẫy):
- khi dùng or sai, do and ưu tiên cao hơn or nên sql hiểu:
  (a and b and c) or d
→ chỉ cần d đúng (user_id is null) là vẫn lấy
→ sẽ lọt đơn cancelled hoặc sai khoảng tiền

- cách khắc phục:
  dùng dấu ngoặc () để gom or:
  and (note like '%gấp%' or user_id is null)

2. quy trình chống bẫy đầu vào:
- công thức:
  offset = (page - 1) * limit
  n là muốn hiển chị trang nào

- trang 3:
  offset = (3 - 1) * 20 = 40

- chặn page ở backend:

  let page = Number(req.query.page);
  let limit = 20;

  if (!page || page < 1) {
      page = 1;
  }

  let offset = (page - 1) * limit;

 đảm bảo page >= 1, tránh offset âm
*/

SELECT order_id,user_id,total_amount,status,note,
    case
        when total_amount > 4000000 then 'Nguy hiểm' else 'Bình thường'
		end as Alert_Level
from Orders
where 
    total_amount between 2000000 and 5000000
    and status != 'CANCELLED'
    and (note like '%gấp%' or (user_id is null))
 order by total_amount desc
limit 20 offset 40;