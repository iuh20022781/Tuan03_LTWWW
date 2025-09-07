package iuh.fit.se.model;

public class User {
    private String username, email, fullName, password;
    public User() {}
    public User(String u, String e, String f, String p){
        this.username = u; this.email = e; this.fullName = f; this.password = p;
    }
    public String getUsername() {return username;}
    public void setUsername(String username) {this.username = username;}
    public String getEmail() {return email;}
    public void setEmail(String email) {this.email = email;}
    public String getFullName() {return fullName;}
    public void setFullName(String fullName) {this.fullName = fullName;}
    public String getPassword() {return password;}
    public void setPassword(String password) {this.password = password;}
}
