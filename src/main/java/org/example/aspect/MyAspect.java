package org.example.aspect;

import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;

@Aspect
public class MyAspect
{
    @Before("execution(* org.example.service.PaymentServiceImp.makePayment())")
    public void printBefore()
    {
        System.out.println("payment started.....");
    }

}
