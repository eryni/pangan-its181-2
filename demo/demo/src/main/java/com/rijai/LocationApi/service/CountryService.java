package com.rijai.LocationApi.service;

import com.rijai.LocationApi.model.Country;
import com.rijai.LocationApi.repository.CountryRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class CountryService implements ICountryService {

    @Autowired
    private CountryRepository repository;

    @Override
    public List<Country> findAll() {
        List<Country> countries = new ArrayList<>();
        repository.findAll().forEach(countries::add);
        return countries;
    }

    @Override
    public Country save(Country country) {
        return repository.save(country);
    }

    @Override
    public Country update(Long id, Country country) {
        Country existing = repository.findById(id).orElseThrow();
        existing.setName(country.getName());
        existing.setLanguage(country.getLanguage());
        return repository.save(existing);
    }

    @Override
    public void deleteById(Long id) {
        repository.deleteById(id);
    }
}
