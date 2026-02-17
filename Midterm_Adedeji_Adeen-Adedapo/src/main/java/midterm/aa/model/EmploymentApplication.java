package midterm.aa.model;

public class EmploymentApplication {
    private String fullName;
    private String contactNumber;
    private String email;
    private String dateAvailable;
    private String salary;

    public EmploymentApplication() {}

    public EmploymentApplication(String fullName, String contactNumber, String email, String dateAvailable, String salary) {
        this.fullName = fullName;
        this.contactNumber = contactNumber;
        this.email = email;
        this.dateAvailable = dateAvailable;
        this.salary = salary;
    }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getContactNumber() { return contactNumber; }
    public void setContactNumber(String contactNumber) { this.contactNumber = contactNumber; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getDateAvailable() { return dateAvailable; }
    public void setDateAvailable(String dateAvailable) { this.dateAvailable = dateAvailable; }

    public String getSalary() { return salary; }
    public void setSalary(String salary) { this.salary = salary; }
}
