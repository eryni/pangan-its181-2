package com.rijai.LocationApi.service;

import com.rijai.LocationApi.model.Country;
import java.util.List;

public interface ICountryService {
    List<Country> findAll();
    Country save(Country country);
    Country update(Long id, Country country);
    void deleteById(Long id);
}
