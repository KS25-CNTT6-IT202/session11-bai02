-- câu lệnh CALL tái hiện lỗi
CALL AddInventory(10, -500);
-- giải thích lỗi:
-- thủ tục không kiểm tra đầu vào cũng như không kiểm tra dữ liệu trước khi update 
-- vì thế nên người dùng nhập số âm nó sẽ trừ trực tiếp vào dữ liệu tồn kho dẫ đến mất hàng, sai lệch 

-- sửa mã nguồn:
-- xóa thủ tục cũ:
DROP PROCEDURE IF EXISTS AddInventory;

-- tạo lại thủ tục:
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    -- Thêm IF ELSE để kiểm tra dữ liệu vào để trước khi cập nhật kho
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    ELSE
        SET MESSAGE_TEXT = 'Số lượng nhập kho phải lớn hơn 0';
    END IF;
END //

DELIMITER ;
