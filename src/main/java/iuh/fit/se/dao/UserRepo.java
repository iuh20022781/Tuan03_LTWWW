package iuh.fit.se.dao;

import iuh.fit.se.model.User;

import java.util.*;

public class UserRepo {
    private static final List<User> USERS = new ArrayList<>();
    public synchronized void add(User u){ USERS.add(u); }
    public synchronized List<User> all(){ return Collections.unmodifiableList(USERS); }
}
