package org.example.search;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.view.RedirectView;

@Controller
public class SearchController
{
    @RequestMapping("/spell")
    public String home()
    {
        System.out.println("going to search");
        return "spell";
    }

    @RequestMapping("/search")
    public RedirectView search(@RequestParam("query") String query)
    {
        String url="https://www.google.com/search?q="+query;
        RedirectView redirectView=new RedirectView();
        redirectView.setUrl(url);
        return redirectView;
    }
}
