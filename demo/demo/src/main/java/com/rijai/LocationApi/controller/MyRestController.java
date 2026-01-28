package com.rijai.LocationApi.controller;

import com.rijai.LocationApi.model.Capital;
import com.rijai.LocationApi.model.Country;
import com.rijai.LocationApi.service.ICapitalService;
import com.rijai.LocationApi.service.ICountryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class MyRestController {

    @Autowired
    private ICapitalService capitalService;

    @Autowired
    private ICountryService countryService;

    @GetMapping("/capitals/all")
    public List<Capital> getAllCapitals() {
        return capitalService.findAll();
    }

    @PostMapping("/capitals/add")
    public Capital addCapital(@RequestBody Capital capital) {
        return capitalService.save(capital);
    }

    @PutMapping("/capitals/edit/{id}")
    public Capital updateCapital(@PathVariable Long id, @RequestBody Capital capitalDetails) {
        return capitalService.update(id, capitalDetails);
    }

    @DeleteMapping("/capitals/delete/{id}")
    public String deleteCapital(@PathVariable Long id) {
        capitalService.deleteById(id);
        return "Capital with ID " + id + " has been deleted.";
    }

    @GetMapping("/countries/all")
    public List<Country> getAllCountries() {
        return countryService.findAll();
    }

    @PostMapping("/countries/add")
    public Country addCountry(@RequestBody Country country) {
        return countryService.save(country);
    }

    @PutMapping("/countries/edit/{id}")
    public Country updateCountry(@PathVariable Long id, @RequestBody Country countryDetails) {
        return countryService.update(id, countryDetails);
    }

    @DeleteMapping("/countries/delete/{id}")
    public String deleteCountry(@PathVariable Long id) {
        countryService.deleteById(id);
        return "Country with ID " + id + " has been deleted.";
    }
}
