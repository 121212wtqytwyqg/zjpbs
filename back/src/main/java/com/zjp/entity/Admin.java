package com.zjp.entity;

public class Admin {
    long adminId_zjp;
    String adminName_zjp;
    String password_zjp;

    public Admin() {
    }

    public Admin(String adminName_zjp, String password_zjp) {
        this.adminName_zjp = adminName_zjp;
        this.password_zjp = password_zjp;
    }

    public long getAdminId_zjp() {
        return adminId_zjp;
    }

    public void setAdminId_zjp(long adminId_zjp) {
        this.adminId_zjp = adminId_zjp;
    }

    public String getAdminName_zjp() {
        return adminName_zjp;
    }

    public void setAdminName_zjp(String adminName_zjp) {
        this.adminName_zjp = adminName_zjp;
    }

    public String getPassword_zjp() {
        return password_zjp;
    }

    public void setPassword_zjp(String password_zjp) {
        this.password_zjp = password_zjp;
    }
}
