package com.rijai.LocationApi.controller;

import com.rijai.LocationApi.model.Country;
import com.rijai.LocationApi.service.ICountryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import java.util.List;

@Controller
public class MyController {

    @Autowired
    private ICountryService countryService;

    @GetMapping("/countries")
    public String findCountries(Model model) {
        List<Country> countries = countryService.findAll();
        model.addAttribute("countries", countries);
        return "showCountries";
    }
}