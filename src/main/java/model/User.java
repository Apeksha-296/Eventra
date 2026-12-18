package model;

public class User {
    public static final String GENERAL_USER = "GENERAL_USER";
    public static final String ORGANIZER = "ORGANIZER";

    private final long id;
    private final String name;
    private final String email;
    private final String phone;
    private final String role;

    public User(long id, String name, String email, String phone, String role) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.role = role;
    }

    public long getId() { return id; }
    public String getName() { return name; }
    public String getEmail() { return email; }
    public String getPhone() { return phone; }
    public String getRole() { return role; }
    public boolean isOrganizer() { return ORGANIZER.equals(role); }
}
