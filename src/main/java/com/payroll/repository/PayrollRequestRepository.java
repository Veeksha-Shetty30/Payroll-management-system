package com.payroll.repository;

import com.payroll.model.PayrollRequest;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface PayrollRequestRepository extends JpaRepository<PayrollRequest, Long> {
    List<PayrollRequest> findByStatus(PayrollRequest.RequestStatus status);
    long countByStatus(PayrollRequest.RequestStatus status);
}

