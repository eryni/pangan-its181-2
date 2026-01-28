package com.rijai.LocationApi.service;

import com.rijai.LocationApi.model.Capital;
import com.rijai.LocationApi.repository.CapitalRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class CapitalService implements ICapitalService {

    @Autowired
    private CapitalRepository capitalRepository;

    @Override
    public List<Capital> findAll() {
        return capitalRepository.findAll();
    }

    @Override
    public Capital findById(Long id) {
        Optional<Capital> result = capitalRepository.findById(id);
        return result.orElseThrow(() -> new RuntimeException("Capital not found for id: " + id));
    }

    @Override
    public Capital save(Capital capital) {
        return capitalRepository.save(capital);
    }

    @Override
    public Capital update(Long id, Capital capitalDetails) {
        // Fetch the existing capital from the DB
        Capital existingCapital = findById(id);

        // Only update fields that are non-null (or non-zero for primitives)
        if (capitalDetails.getName() != null) {
            existingCapital.setName(capitalDetails.getName());
        }

        if (capitalDetails.getArea() != 0) {  // area is a double
            existingCapital.setArea(capitalDetails.getArea());
        }

        if (capitalDetails.getPopulation() != 0) {  // population is long
            existingCapital.setPopulation(capitalDetails.getPopulation());
        }

        if (capitalDetails.getFlag() != null) {
            existingCapital.setFlag(capitalDetails.getFlag());
        }

        // Automatically keep the current country if none is provided
        if (capitalDetails.getCountry() != null) {
            existingCapital.setCountry(capitalDetails.getCountry());
        } else {
            // do nothing, keep existingCapital.getCountry() as is
        }

        return capitalRepository.save(existingCapital);
    }

    @Override
    public void deleteById(Long id) {
        capitalRepository.deleteById(id);
    }
}