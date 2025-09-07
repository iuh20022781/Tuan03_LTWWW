package iuh.fit.se.model;

import java.io.Serializable;
import java.time.LocalDate;

public class Student implements Serializable {
    private String firstName, lastName, email, gender, address, country, state, city;
    private LocalDate birthday;
    private String[] hobbies;
    private String qualification;

    public Student() {}

    public Student(String firstName, String lastName, String email, String gender,
                   LocalDate birthday, String address, String country,
                   String state, String city, String[] hobbies, String qualification) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.gender = gender;
        this.birthday = birthday;
        this.address = address;
        this.country = country;
        this.state = state;
        this.city = city;
        this.hobbies = hobbies;
        this.qualification = qualification;
    }

    // getters & setters
    public String getFirstName() {return firstName;}
    public void setFirstName(String firstName) {this.firstName = firstName;}
    public String getLastName() {return lastName;}
    public void setLastName(String lastName) {this.lastName = lastName;}
    public String getEmail() {return email;}
    public void setEmail(String email) {this.email = email;}
    public String getGender() {return gender;}
    public void setGender(String gender) {this.gender = gender;}
    public LocalDate getBirthday() {return birthday;}
    public void setBirthday(LocalDate birthday) {this.birthday = birthday;}
    public String getAddress() {return address;}
    public void setAddress(String address) {this.address = address;}
    public String getCountry() {return country;}
    public void setCountry(String country) {this.country = country;}
    public String getState() {return state;}
    public void setState(String state) {this.state = state;}
    public String getCity() {return city;}
    public void setCity(String city) {this.city = city;}
    public String[] getHobbies() {return hobbies;}
    public void setHobbies(String[] hobbies) {this.hobbies = hobbies;}
    public String getQualification() {return qualification;}
    public void setQualification(String qualification) {this.qualification = qualification;}
}
