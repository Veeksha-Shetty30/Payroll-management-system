package com.payroll.service;

import com.payroll.model.PayrollRequest;
import com.payroll.repository.PayrollRequestRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class PayrollRequestService {

    private final PayrollRequestRepository requestRepository;

    public PayrollRequestService(PayrollRequestRepository requestRepository) {
        this.requestRepository = requestRepository;
    }

    public List<PayrollRequest> getAllRequests() {
        return requestRepository.findAll();
    }

    public List<PayrollRequest> getPendingRequests() {
        return requestRepository.findByStatus(PayrollRequest.RequestStatus.PENDING);
    }

    public Optional<PayrollRequest> getById(Long id) {
        return requestRepository.findById(id);
    }

    public PayrollRequest save(PayrollRequest request) {
        return requestRepository.save(request);
    }

    public void approve(Long id) {
        requestRepository.findById(id).ifPresent(r -> {
            r.setStatus(PayrollRequest.RequestStatus.APPROVED);
            requestRepository.save(r);
        });
    }

    public void reject(Long id) {
        requestRepository.findById(id).ifPresent(r -> {
            r.setStatus(PayrollRequest.RequestStatus.REJECTED);
            requestRepository.save(r);
        });
    }

    public long countPending() {
        return requestRepository.countByStatus(PayrollRequest.RequestStatus.PENDING);
    }
}

