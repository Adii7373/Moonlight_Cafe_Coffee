package com.coding;

import org.hibernate.query.Query;

import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.List;
 
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class Addcontroller {
    
    // Create a single Userservice for storing users
    UserDao userDao = new UserDao();
    

    @RequestMapping("/")
    public String home() {
        return "index";
    }
    
    
    @GetMapping("/login")
    public String showloginform() {
        return "index";
    }
    
    
    @PostMapping("/login")
    public ModelAndView loginuser(@RequestParam("email") String email, 
                                @RequestParam("password") String password, 
                                HttpServletRequest request) {
        
        System.out.println("Login attempt - Email: " + email + ", Password: " + password);
        
        boolean valid = userDao.validateUser(email, password);
        System.out.println("Validation result: " + valid);
        
        if(valid) {
            Registerdata currentuser = userDao.getUserByEmail(email);
            
            if(currentuser != null) {
                HttpSession session = request.getSession();
                session.setAttribute("loggedInUser", currentuser);
                System.out.println("User stored in session, redirecting to welcome page");
                
                ModelAndView modelAndView = new ModelAndView("redirect:/welcome");
                return modelAndView;
            } else {
                System.out.println("User object is null despite valid credentials");
                return new ModelAndView("index", "error", "User not found!");
            }
        } else {
            System.out.println("Invalid credentials");
            return new ModelAndView("index", "error", "Invalid login! Please register first.");
        }
    }
    
    @GetMapping("/welcome")
    public String welcomepage(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        Registerdata currentuser = (Registerdata) session.getAttribute("loggedInUser");
        model.addAttribute("fullname", currentuser.getFullname());
        return "welcome";
    }
    
    @RequestMapping("/register")
    public String showRegisterpage() {
        return "register";
    }
    
    
    @PostMapping("/register")
    public ModelAndView showRegisterpage(@RequestParam("email") String email, 
                                       @RequestParam("fullname") String fullname, 
                                       @RequestParam("phonenumber") String phonenumber, 
                                       @RequestParam("password") String password) {
    
        Registerdata users = new Registerdata(email, fullname, phonenumber, password);
        userDao.saveUser(users);
        
        return new ModelAndView("index", "message", "Registration is Successful! Please login!");
    }
    
    
    @PostMapping("/logout")
    public ModelAndView logout(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        return new ModelAndView("index", "message", "You have been logged out successfully");
    }
    
    
    @GetMapping("/dashboard")
    public String showdashboardpage(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        // Get logged in user and add to model
        Registerdata currentuser = (Registerdata) session.getAttribute("loggedInUser");
        model.addAttribute("user", currentuser);
        
        return "dashboard";
    }
    
    
    @PostMapping("/dashboard")
    public String showingdashboardpage(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        // Get logged in user and add to model
        Registerdata currentuser = (Registerdata) session.getAttribute("loggedInUser");
        model.addAttribute("user", currentuser);
        
        return "dashboard";
    }
    
    // FIXED: Changed mapping from "/ordersmy" to "/Myorders" to match JSP
    @PostMapping("/mineorders")
    public String postorders(Model model, HttpServletRequest request) {
        
        HttpSession httpSession = request.getSession();
        Registerdata loggedUser = (Registerdata) httpSession.getAttribute("loggedInUser");

        if (loggedUser == null) {
            System.out.println("No user found in session - redirecting to login");
            return "redirect:/login";
        }

        int userId = loggedUser.getId();
        

        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction tx = null;
        List<Orders> ordersList = null;

        try {
            tx = session.beginTransaction();
            
            Query<Orders> query = session.createQuery("FROM Orders WHERE user.id = :userId", Orders.class);
            query.setParameter("userId", userId);
            
            ordersList = query.list();
            
            
            tx.commit();
            
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }

        model.addAttribute("user", loggedUser);
        model.addAttribute("ordersList", ordersList);

        return "Myorders";
    }

    // FIXED: Changed mapping from "/ordersmy" to "/Myorders" to match JSP
    @GetMapping("/mineorders")
    public String viewOrders(Model model, HttpServletRequest request) {
        
        HttpSession httpSession = request.getSession();
        Registerdata loggedUser = (Registerdata) httpSession.getAttribute("loggedInUser");

        if (loggedUser == null) {
            return "redirect:/login";
        }

        int userId = loggedUser.getId();

        Session session = Hibernateutil.getSessionFactory().openSession();
        try {
            Query<Orders> query = session.createQuery("FROM Orders WHERE user.id = :userId", Orders.class);
            query.setParameter("userId", userId);
            List<Orders> ordersList = query.list();

            model.addAttribute("user", loggedUser);
            model.addAttribute("ordersList", ordersList);
            
        } finally {
            session.close();
        }

        return "Myorders";
    }
    
    
    @GetMapping("/ordertaken")
    public String showOrdertake(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        // Get logged in user and add to model
        Registerdata currentuser = (Registerdata) session.getAttribute("loggedInUser");
        model.addAttribute("user", currentuser);
        
        // Get coffee parameter from URL if exists
        String coffeeName = request.getParameter("coffee");
        if (coffeeName != null && !coffeeName.isEmpty()) {
            // Decode URL parameter and add to model
            String decodedCoffeeName = URLDecoder.decode(coffeeName, StandardCharsets.UTF_8);
            model.addAttribute("selectedCoffee", decodedCoffeeName);
        }
        
        return "Ordertaken";
    }
    
    @PostMapping("/ordertaken")
    public String postOrdertaken(@RequestParam("date") String date, 
                               @RequestParam("ordername") String ordername, 
                               @RequestParam("quantity") int quantity, 
                               HttpServletRequest request) {
        
        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        
        try {
            HttpSession httpsession = request.getSession();
            Registerdata loggedUser = (Registerdata) httpsession.getAttribute("loggedInUser");
            
            if(loggedUser == null) {
                return "redirect:/login";
            }
            
            Orders orders = new Orders();
            orders.setDate(date);
            orders.setOrdername(ordername);
            orders.setQuantity(quantity);
            orders.setUser(loggedUser);
            
            session.persist(orders);
            tx.commit();
            
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
        
        return "redirect:/dashboard";
    }
    
    
    @GetMapping("/profilelogin")
    public String showProfilepage(HttpServletRequest request, Model model)
    {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        // Get logged in user and add to model
        Registerdata currentuser = (Registerdata) session.getAttribute("loggedInUser");
        model.addAttribute("user", currentuser);
        
        return "Profile";
    }
    
    
    @PostMapping("/profilelogin")
    public String Deletetheprofile(HttpServletRequest request)
    {
        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction transaction = session.beginTransaction();
        
        HttpSession httpsession = request.getSession();
        Registerdata loggedUser = (Registerdata) httpsession.getAttribute("loggedInUser");
        
        try {
        
            Registerdata userdelete = session.get(Registerdata.class, loggedUser.getId());
            
            if(userdelete!=null)
            {
                session.remove(userdelete);
                transaction.commit();
                System.out.println(loggedUser);
            }
            
        
            httpsession.invalidate();
         
            
        
            session.close();
            
            
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return "redirect:/";
    }
    
    @PostMapping("/profilelogout")
    public ModelAndView Profilelogout(HttpServletRequest request)
    {
        HttpSession session = request.getSession(false);
        
        if(session!=null)
        {
            session.invalidate();
        }
        
        return new ModelAndView("index","message","You are logout");
  
    }
    
    
    @GetMapping("/Coffeeai")
    public String showAIpage(HttpServletRequest request, Model model)
    {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        // Get logged in user and add to model
        Registerdata currentuser = (Registerdata) session.getAttribute("loggedInUser");
        model.addAttribute("user", currentuser);
        
        return "CoffeeAI";
    }
    
    
    @PostMapping("/Coffeeai")
    public String AIpagework(@RequestParam("userMessage") String userMessage,
                             @RequestParam(value = "maxPrice", required = false) Double maxPrice,
                             HttpServletRequest request,
                             Model model) {
        
        HttpSession httpsession = request.getSession(false);
        if (httpsession == null || httpsession.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        // Get logged in user and add to model
        Registerdata currentuser = (Registerdata) httpsession.getAttribute("loggedInUser");
        model.addAttribute("user", currentuser);
        
        try {
            if (maxPrice == null) {
                model.addAttribute("aiResponse", "Please enter a maximum price to filter coffees.");
                return "CoffeeAI";
            }

            CoffeeDao coffeeDao = new CoffeeDao();
            List<Coffee> coffees = coffeeDao.getAllCoffeesByMaxPrice(maxPrice);

            if (coffees.isEmpty()) {
                model.addAttribute("aiResponse", "No coffees found under ₹" + maxPrice);
                return "CoffeeAI";
            }

            StringBuilder menu = new StringBuilder("Here are our coffees under ₹" + maxPrice + ":\n");
            for (Coffee c : coffees) {
                menu.append(c.getName()).append(" - ₹").append(c.getPrice()).append("\n");
            }

            String prompt = "You are a barista. The user asked: " + userMessage +
                            ". Here is the menu of coffees under ₹" + maxPrice + ":\n" + menu;

            String aiResponse = AIService.askAI(prompt);

            model.addAttribute("aiResponse", aiResponse);
            model.addAttribute("coffees", coffees);

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("aiResponse", "An error occurred while contacting the AI service.");
        }

        return "CoffeeAI";
    }
    
    
    
    @GetMapping("/admin_data")
    public String Showadmindata() {
        return "admin_data";   // This shows the admin login form
    }

    @PostMapping("/admin_data")
    public String Postdetails(@RequestParam("adminname") String adminname,
                              @RequestParam("adminpassword") String password,
                              HttpServletRequest request) {
        
        System.out.println("Admin login attempt: " + adminname);
        
        if(adminname.equals("Aditya0123") && password.equals("Shriradha")) {
            // Create admin session
            HttpSession session = request.getSession();
            session.setAttribute("adminLoggedIn", true);
            System.out.println("Admin authentication successful - redirecting to finaladmin");
            return "redirect:/finaladmin"; // FIXED: Proper redirect
        } else {
            System.out.println("Admin authentication failed");
            return "redirect:/admin_data?error=Invalid credentials";
        }
    }
    
    @GetMapping("/finaladmin")
    public String showAdminPage(Model model, HttpServletRequest request) {
        System.out.println("GET /finaladmin called");
        
        HttpSession httpsession = request.getSession();
        Boolean adminLoggedIn = (Boolean) httpsession.getAttribute("adminLoggedIn");
        
        if (adminLoggedIn == null || !adminLoggedIn) {
            return "redirect:/admin_data";
        }
        
        Session session = Hibernateutil.getSessionFactory().openSession();
        
        try {
            // Get ALL orders
            Query<Orders> ordersQuery = session.createQuery("FROM Orders", Orders.class);
            List<Orders> ordersList = ordersQuery.list();
            
            // Get ALL users
            Query<Registerdata> usersQuery = session.createQuery("FROM Registerdata", Registerdata.class);
            List<Registerdata> users = usersQuery.list();
            
            
            Query<Coffee> coffeequery = session.createQuery("From Coffee",Coffee.class);
            List<Coffee> coffee = coffeequery.list();
            
            
            System.out.println("Orders found: " + (ordersList != null ? ordersList.size() : "null"));
            System.out.println("Users found: " + (users != null ? users.size() : "null"));
            System.out.println("Coffee found:"+ (coffee!=null ? coffee.size() : "null"));
            
            // Add BOTH to model
            model.addAttribute("ordersList", ordersList);
            model.addAttribute("users", users);
            model.addAttribute("coffee",coffee);
            model.addAttribute("totalOrders", ordersList != null ? ordersList.size() : 0);
            model.addAttribute("totalUsers", users != null ? users.size() : 0);
            
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            session.close();
        }
        
        return "finaladmin";
    }

    @PostMapping("/finaladmin")
    public String showiAdminPage(Model model, HttpServletRequest request) {
        System.out.println("GET /finaladmin called");
        
        HttpSession httpsession = request.getSession();
        Boolean adminLoggedIn = (Boolean) httpsession.getAttribute("adminLoggedIn");
        
        if (adminLoggedIn == null || !adminLoggedIn) {
            return "redirect:/admin_data";
        }
        
        Session session = Hibernateutil.getSessionFactory().openSession();
        
        try {
            // Get ALL orders
            Query<Orders> ordersQuery = session.createQuery("FROM Orders", Orders.class);
            List<Orders> ordersList = ordersQuery.list();
            
            // Get ALL users
            Query<Registerdata> usersQuery = session.createQuery("FROM Registerdata", Registerdata.class);
            List<Registerdata> users = usersQuery.list();
            
            Query<Coffee> coffeequery = session.createQuery("FROM Coffee", Coffee.class);
            List<Coffee> coffee = coffeequery.list();
            
            System.out.println("Orders found: " + (ordersList != null ? ordersList.size() : "null"));
            System.out.println("Users found: " + (users != null ? users.size() : "null"));
            System.out.println("Coffee found:" + (coffee != null ? coffee.size() : "null"));
            
            // Add BOTH to model
            model.addAttribute("ordersList", ordersList);
            model.addAttribute("users", users);
            model.addAttribute("coffee", coffee);
            model.addAttribute("totalOrders", ordersList != null ? ordersList.size() : 0);
            model.addAttribute("totalUsers", users != null ? users.size() : 0);
            model.addAttribute("totalCoffee", coffee != null ? coffee.size() : 0);
            
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            session.close();
        }
        
        return "finaladmin";
    }

    // Delete User
    @PostMapping("/deleteUser")
    public String deleteUser(@RequestParam("userId") int userId, HttpServletRequest request) {
        HttpSession httpsession = request.getSession();
        Boolean adminLoggedIn = (Boolean) httpsession.getAttribute("adminLoggedIn");
        
        if (adminLoggedIn == null || !adminLoggedIn) {
            return "redirect:/admin_data";
        }
        
        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        
        try {
            Registerdata user = session.get(Registerdata.class, userId);
            if (user != null) {
                session.remove(user);
                tx.commit();
                System.out.println("User deleted: " + userId);
            }
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
        
        return "redirect:/finaladmin";
    }

    // Delete Order
    @PostMapping("/deleteOrder")
    public String deleteOrder(@RequestParam("orderId") int orderId, HttpServletRequest request) {
        HttpSession httpsession = request.getSession();
        Boolean adminLoggedIn = (Boolean) httpsession.getAttribute("adminLoggedIn");
        
        if (adminLoggedIn == null || !adminLoggedIn) {
            return "redirect:/admin_data";
        }
        
        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        
        try {
            Orders order = session.get(Orders.class, orderId);
            if (order != null) {
                session.remove(order);
                tx.commit();
                System.out.println("Order deleted: " + orderId);
            }
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
        
        return "redirect:/finaladmin";
    }

    // Delete Coffee
    @PostMapping("/deleteCoffee")
    public String deleteCoffee(@RequestParam("coffeeId") int coffeeId, HttpServletRequest request) {
        HttpSession httpsession = request.getSession();
        Boolean adminLoggedIn = (Boolean) httpsession.getAttribute("adminLoggedIn");
        
        if (adminLoggedIn == null || !adminLoggedIn) {
            return "redirect:/admin_data";
        }
        
        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        
        try {
            Coffee coffee = session.get(Coffee.class, coffeeId);
            if (coffee != null) {
                session.remove(coffee);
                tx.commit();
                System.out.println("Coffee deleted: " + coffeeId);
            }
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
        
        return "redirect:/finaladmin";
    }

    // Delete All Users
    @PostMapping("/deleteAllUsers")
    public String deleteAllUsers(HttpServletRequest request) {
        HttpSession httpsession = request.getSession();
        Boolean adminLoggedIn = (Boolean) httpsession.getAttribute("adminLoggedIn");
        
        if (adminLoggedIn == null || !adminLoggedIn) {
            return "redirect:/admin_data";
        }
        
        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        
        try {
            Query query = session.createQuery("DELETE FROM Registerdata",Registerdata.class);
            int deletedCount = query.executeUpdate();
            
             
            
            tx.commit();
            System.out.println("All users deleted. Count: " + deletedCount);
 
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
        
        return "redirect:/finaladmin";
    }
    
    
    // Delete All Orders
    @PostMapping("/deleteAllOrders")
    public String deleteAllOrders(HttpServletRequest request) {
        HttpSession httpsession = request.getSession();
        Boolean adminLoggedIn = (Boolean) httpsession.getAttribute("adminLoggedIn");
        
        if (adminLoggedIn == null || !adminLoggedIn) {
            return "redirect:/admin_data";
        }
        
        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        
        try {
            Query query = session.createQuery("DELETE FROM Orders",Orders.class);
            int deletedCount = query.executeUpdate();
            tx.commit();
            System.out.println("All orders deleted. Count: " + deletedCount);
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
        
        return "redirect:/finaladmin";
    }

    // Delete All Coffees
    @PostMapping("/deleteAllCoffees")
    public String deleteAllCoffees(HttpServletRequest request) {
        HttpSession httpsession = request.getSession();
        Boolean adminLoggedIn = (Boolean) httpsession.getAttribute("adminLoggedIn");
        
        if (adminLoggedIn == null || !adminLoggedIn) {
            return "redirect:/admin_data";
        }
        
        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        
        try {
            Query query = session.createQuery("DELETE FROM Coffee",Coffee.class);
            int deletedCount = query.executeUpdate();
            tx.commit();
            System.out.println("All coffees deleted. Count: " + deletedCount);
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
        
        return "redirect:/finaladmin";
    }
  
}