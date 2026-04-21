package com.example.demo.Home.dtos;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

public class UserDTO {

	@NotBlank(message = "Ime je obavezno")
    @Size(min = 2, max = 30, message = "Ime mora imati između 2 i 30 karaktera")
    private String firstName;

    @NotBlank(message = "Prezime je obavezno")
    @Size(min = 2, max = 30, message = "Prezime mora imati između 2 i 30 karaktera")
    private String lastName;

    @NotBlank(message = "Korisničko ime je obavezno")
    @Size(min = 4, max = 20, message = "Korisničko ime mora imati između 4 i 20 karaktera")
    @Pattern(regexp = "^[a-zA-Z0-9._]+$", message = "Korisničko ime može sadržati samo slova, brojeve, tačku i donju crtu")
    private String username;

    @NotBlank(message = "Lozinka je obavezna")
    @Size(min = 6, message = "Lozinka mora imati najmanje 6 karaktera")
    @Pattern(regexp = ".*[0-9].*", message = "Lozinka mora sadržati bar jedan broj")
    private String password;

    @NotBlank(message = "Adresa je obavezna")
    private String address;

    @NotBlank(message = "Broj telefona je obavezan")
    @Pattern(regexp = "^(\\+381|0)[6-9][0-9]{7,8}$", message = "Format telefona nije ispravan (npr. 0641234567)")
    private String phone;

	public String getFirstName() {
		return firstName;
	}

	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}

	public String getLastName() {
		return lastName;
	}

	public void setLastName(String lastName) {
		this.lastName = lastName;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}
    
    
}
