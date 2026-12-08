package org.example.controller;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;

import static org.apache.taglibs.standard.functions.Functions.startsWith;

public class MyInterceptor implements HandlerInterceptor
{
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
       String name=request.getParameter("name");
       if (name.startsWith("a"))
       {
           response.setContentType("text/html");
           response.getWriter().println("Name Should Not Start With A");
           return false;
       }
        System.out.println("this is pre-handler");
        return true;
    }

    @Override
    public void postHandle(HttpServletRequest request, HttpServletResponse response, Object handler, ModelAndView modelAndView) throws Exception
    {
        System.out.println("this is post handler method");

        HandlerInterceptor.super.postHandle(request, response, handler, modelAndView);
    }

    @Override
    public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, Exception ex) throws Exception
    {
        System.out.println("this is after completion method");
        
        HandlerInterceptor.super.afterCompletion(request, response, handler, ex);
    }
}
