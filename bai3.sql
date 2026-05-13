DROP PROCEDURE IF EXISTS TinhChiPhiXuatVien;

DELIMITER //

CREATE PROCEDURE TinhChiPhiXuatVien(
    INOUT p_total_cost DECIMAL(15,2),
    IN p_patient_type VARCHAR(20),
    OUT p_message VARCHAR(100)
)
BEGIN
    DECLARE v_patient_type VARCHAR(20);

    SET v_patient_type = UPPER(TRIM(p_patient_type));

    IF p_total_cost IS NULL OR p_total_cost < 0 THEN
        SET p_total_cost = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';

    ELSEIF v_patient_type = 'BHYT' THEN
        SET p_total_cost = p_total_cost * 0.20;
        SET p_message = 'Đã tính toán xong';

    ELSEIF v_patient_type = 'VIP' THEN
        SET p_total_cost = p_total_cost * 0.90;
        SET p_message = 'Đã tính toán xong';

    ELSEIF v_patient_type = 'THUONG' THEN
        SET p_total_cost = p_total_cost;
        SET p_message = 'Đã tính toán xong';

    ELSE
        SET p_total_cost = 0;
        SET p_message = 'Lỗi: Diện bệnh nhân không hợp lệ';
    END IF;
END //

DELIMITER ;

SET @total_cost = 1000000;
CALL TinhChiPhiXuatVien(@total_cost, 'BHYT', @message);
SELECT @total_cost AS so_tien_phai_thu, @message AS thong_bao;

SET @total_cost = 1000000;
CALL TinhChiPhiXuatVien(@total_cost, 'VIP', @message);
SELECT @total_cost AS so_tien_phai_thu, @message AS thong_bao;

SET @total_cost = 1000000;
CALL TinhChiPhiXuatVien(@total_cost, 'THUONG', @message);
SELECT @total_cost AS so_tien_phai_thu, @message AS thong_bao;

SET @total_cost = -500000;
CALL TinhChiPhiXuatVien(@total_cost, 'BHYT', @message);
SELECT @total_cost AS so_tien_phai_thu, @message AS thong_bao;

