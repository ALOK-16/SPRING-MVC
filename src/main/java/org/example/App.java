package org.example;

import org.example.service.PaymentService;
import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

public class App
{
    public static void main( String[] args )
    {
        ApplicationContext context=new ClassPathXmlApplicationContext("Webapp/WEB-INF/dispatcher-servlet.xml");
        PaymentService paymentObject=context.getBean("payment", PaymentService.class);
        paymentObject.makePayment();

    }
}
