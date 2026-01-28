package com.rijai.LocationApi.controller;

import com.rijai.LocationApi.model.Capital;
import com.rijai.LocationApi.service.ICapitalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/capitals")
public class MyRestController {

    @Autowired
    private ICapitalService capitalService;

    @GetMapping("/all")
    public List<Capital> getAllCapitals() {
        return capitalService.findAll();
    }

    @PostMapping("/add")
    public Capital addCapital(@RequestBody Capital capital) {
        return capitalService.save(capital);
    }

    @PutMapping("/edit/{id}")
    public Capital updateCapital(@PathVariable Long id, @RequestBody Capital capitalDetails) {
        return capitalService.update(id, capitalDetails);
    }

    @DeleteMapping("/delete/{id}")
    public String deleteCapital(@PathVariable Long id) {
        capitalService.deleteById(id);
        return "Capital with ID " + id + " has been deleted.";
    }
}