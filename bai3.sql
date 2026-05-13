use RikkeiClinicDB;

-- input:
-- p_total_cost  : tổng chi phí
-- p_patient_type : diện bệnh nhân

-- output:
-- p_final_amount : số tiền cuối cùng phải trả
-- p_message : thông báo trạng thái

drop procedure if exists CalculateHospitalFee;

delimiter //

create procedure CalculateHospitalFee(
    in p_total_cost decimal(18,2),
    in p_patient_type varchar(20),
    out p_final_amount decimal(18,2),
    out p_message varchar(100)
)
begin

    if p_total_cost < 0 then

        set p_final_amount = 0;
        set p_message = 'Loi: Chi phi khong hop le';

    else

        if p_patient_type = 'BHYT' then

            set p_final_amount = p_total_cost * 0.2;

        elseif p_patient_type = 'VIP' then

            set p_final_amount = p_total_cost * 0.9;

        elseif p_patient_type = 'THUONG' then

            set p_final_amount = p_total_cost;

        else

            set p_final_amount = p_total_cost;

        end if;

        set p_message = 'Da tinh toan xong';

    end if;

end //

delimiter ;

call CalculateHospitalFee(1000000,'BHYT',@money,@msg);
select @money,@msg;

call CalculateHospitalFee(1000000,'VIP',@money,@msg);
select @money,@msg;

call CalculateHospitalFee(1000000,'THUONG',@money,@msg);
select @money,@msg;

call CalculateHospitalFee(-500000,'VIP',@money,@msg);
select @money,@msg;