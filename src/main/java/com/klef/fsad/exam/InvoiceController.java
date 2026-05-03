package com.klef.fsad.exam;

import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/invoices")
public class InvoiceController {

    private final InvoiceService service;

    public InvoiceController(InvoiceService service) {
        this.service = service;
    }

    @PostMapping
    public ResponseEntity<Invoice> addInvoice(@Valid @RequestBody Invoice invoice) {
        Invoice saved = service.addInvoice(invoice);
        return ResponseEntity.ok(saved);
    }

    @GetMapping
    public ResponseEntity<List<Invoice>> getAllInvoices() {
        List<Invoice> invoices = service.getAllInvoices();
        return ResponseEntity.ok(invoices);
    }
}
