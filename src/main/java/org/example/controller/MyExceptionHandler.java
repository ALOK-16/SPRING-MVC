package org.example.controller;

import org.springframework.http.HttpStatus;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseStatus;

@ControllerAdvice
public class MyExceptionHandler
{
    //handling NULL POINTER exception in our spring mvc
    @ResponseStatus(value = HttpStatus.INTERNAL_SERVER_ERROR)
    @ExceptionHandler(NullPointerException.class)
    public String exceptionHandlerNullPointer(Model m)
    {
        m.addAttribute("msg","Null Pointer Exception Has Occured");
        return "null_page";
    }

    //handling NUMBER FORMAT exception in our spring mvc
    @ResponseStatus(value = HttpStatus.INTERNAL_SERVER_ERROR)
    @ExceptionHandler(value = NumberFormatException.class)
    public String exceptionHandlerNumberFormat(Model m)
    {
        m.addAttribute("msg","Number Format Exception Has Occurred");
        return "null_page";
    }

    @ResponseStatus(value = HttpStatus.INTERNAL_SERVER_ERROR)
    @ExceptionHandler(value = Exception.class)
    public String exceptionHandlerGeneric(Model m)
    {
        m.addAttribute("msg","Exception Has Occurred");
        return "null_page";
    }
}
