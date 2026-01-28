package com.rijai.LocationApi.service;

import com.rijai.LocationApi.model.Capital;
import java.util.List;

public interface ICapitalService {
    List<Capital> findAll();
    Capital findById(Long id);
    Capital save(Capital capital);
    Capital update(Long id, Capital capital);
    void deleteById(Long id);
}