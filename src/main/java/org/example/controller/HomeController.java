package org.example.controller;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.example.model.User;
import org.example.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Controller
public class HomeController
{

    private static final Log log = LogFactory.getLog(HomeController.class);
    @Autowired
    private UserService userService;

    @RequestMapping("/homes")
    public String homes()
    {
        return "homes";
    }
    @RequestMapping("/welcome")
    public String welcome(@RequestParam("name") String name,Model m)
    {
        System.out.println(name);
        m.addAttribute("name",name);
        return "welcome";
    }



    @RequestMapping("/home")
    public String home(Model model)
    {
        System.out.println("this is home url");
        model.addAttribute("name","henry");
        model.addAttribute("id",14532);
        List<String> friends=new ArrayList<>();
        friends.add("alok");
        friends.add("sahil");
        friends.add("harsh");
        friends.add("satyam");
        model.addAttribute("friend",friends);
        return "index";
    }


    @RequestMapping("/about")
    public String about()
    {
        //does this to show exception handler example
        String str=null;
        System.out.println(str.length());
        System.out.println("this is about url");
        return "about";
    }

    @RequestMapping("/help")
    public String help()
    {
        return "help";
    }

    @RequestMapping(path ="/actiondone",method =RequestMethod.POST)
    public String done(@ModelAttribute User user, BindingResult bindingResult, Model model)
    {
        if (bindingResult.hasErrors())
        {
            return "help";
        }
        //System.out.println(user);
        this.userService.createUser(user);
        return "success";
    }


    /*
    @RequestMapping(path ="/actiondone",method =RequestMethod.POST)
    public String done(@RequestParam("name")String username,
                       @RequestParam("surname") String surname,
                       @RequestParam("age") String age,
                       @RequestParam("gender") String gender,
                       @RequestParam("number") String number,
                       @RequestParam("email") String email,
                       @RequestParam("password") String password,Model model)
    {
//        String name=request.getParameter("name");
//        String surname = request.getParameter("surname");
//        String age= request.getParameter("age");
//        String sex=request.getParameter("gender");
//        String tele=request.getParameter("number");
//        String email=request.getParameter("email");
//        String password=request.getParameter("password");
//
//        System.out.println("Your Name is :"+username);
//        System.out.println("Your SurName is :"+surname);
//        System.out.println("Your Age is :"+age);
//        System.out.println("Your Gender is :"+gender);
//        System.out.println("Your Phone Number is :"+number);
//        System.out.println("Your Email is :"+email);
//        System.out.println("Your Password is :"+password);

        //creating user Object
        User user = new User();
        user.setName(username);
        user.setSurname(surname);
        user.setAge(age);
        user.setGender(gender);
        user.setNumber(number);
        user.setEmail(email);
        user.setPassword(password);

       //passing object to model attribute
        model.addAttribute("user",user);
        System.out.println(user);

//        without creating object
//        model.addAttribute("name",username);
//        model.addAttribute("surname",surname);
//        model.addAttribute("age",age);
//        model.addAttribute("gender",gender);
//        model.addAttribute("number",number);
//        model.addAttribute("email",email);
//        model.addAttribute("password",password);



        System.out.println("this is help controller");

        return "success";
    } */

    @RequestMapping("/hell")
    public ModelAndView hell()
    {
        System.out.println("this is hell controller");
        //creating model and view object
        ModelAndView modelAndView=new ModelAndView();
        //setting the data of model and view object
        modelAndView.addObject("name","satyam");
        modelAndView.addObject("id","432");
        LocalDateTime now= LocalDateTime.now();
        modelAndView.addObject("datetime",now);
        //setting the view name
        modelAndView.setViewName("hell");
        return modelAndView;
    }

//    //handling NULL POINTER exception in our spring mvc
//    @ResponseStatus(value = HttpStatus.INTERNAL_SERVER_ERROR)
//    @ExceptionHandler({NullPointerException.class, NumberFormatException.class})
//    public String exceptionHandlerNullPointer(Model m)
//    {
//        m.addAttribute("msg","Null Pointer Exception Has Occured");
//        return "null_page";
//    }
//
//    //handling NUMBER FORMAT exception in our spring mvc
//    @ResponseStatus(value = HttpStatus.INTERNAL_SERVER_ERROR)
//    @ExceptionHandler(value = NumberFormatException.class)
//    public String exceptionHandlerNumberFormat(Model m)
//    {
//        m.addAttribute("msg","Number Format Exception Has Occurred");
//        return "null_page";
//    }
//
//    @ResponseStatus(value = HttpStatus.INTERNAL_SERVER_ERROR)
//    @ExceptionHandler(value = Exception.class)
//    public String exceptionHandlerGeneric(Model m)
//    {
//        m.addAttribute("msg","Exception Has Occurred");
//        return "null_page";
//    }


}
