package dev.ivanov.productservice.domain;


import dev.ivanov.productservice.api.ProductCreateRequest;
import dev.ivanov.productservice.api.ProductUpdateRequest;
import dev.ivanov.productservice.domain.db.ProductEntity;

public interface ProductService {
    ProductEntity create(ProductCreateRequest createRequest);
    ProductEntity update(Long id, ProductUpdateRequest updateRequest);
    ProductEntity getById(Long id);
    void delete(Long id);
}
