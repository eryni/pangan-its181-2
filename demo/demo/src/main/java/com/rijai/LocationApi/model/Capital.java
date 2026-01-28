package com.rijai.LocationApi.model;

import javax.persistence.*;
import java.util.Objects;

@Entity
@Table(name="capitals")
public class Capital {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private long id;

    private String name;
    private double area;
    private long population;
    private String flag;

    @OneToOne
    @JoinColumn(name = "country_id")
    private Country country;

    public Capital() {
    }

    public Capital(long id, String name, double area, long population, String flag, Country country) {
        this.id = id;
        this.name = name;
        this.area = area;
        this.population = population;
        this.flag = flag;
        this.country = country;
    }

    // Getters and Setters
    public long getId() { return id; }
    public void setId(long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getArea() { return area; }
    public void setArea(double area) { this.area = area; }

    public long getPopulation() { return population; }
    public void setPopulation(long population) { this.population = population; }

    public String getFlag() { return flag; }
    public void setFlag(String flag) { this.flag = flag; }

    public Country getCountry() { return country; }
    public void setCountry(Country country) { this.country = country; }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Capital capital = (Capital) o;
        return id == capital.id && Double.compare(capital.area, area) == 0 && population == capital.population && Objects.equals(name, capital.name) && Objects.equals(flag, capital.flag);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, name, area, population, flag);
    }

    @Override
    public String toString() {
        return "Capital{" + "id=" + id + ", name='" + name + '\'' + ", population=" + population + '}';
    }
}