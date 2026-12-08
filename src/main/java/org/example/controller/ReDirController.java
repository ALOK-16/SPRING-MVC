package org.example.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.view.RedirectView;

@Controller
public class ReDirController
{
    @RequestMapping("/one")
    public String one()
    {
        System.out.println("this is first handler");
        return "redirect:/two";
    }

//    @RequestMapping("/one")
//    public RedirectView one()
//    {
//        System.out.println("this is first handler");
//       RedirectView redirectView= new RedirectView();
//       redirectView.setUrl("two");
//        return redirectView;
//    }
    @RequestMapping("/two")
    public String two()
    {
        System.out.println("this is second handler");
        return "";
    }

}
