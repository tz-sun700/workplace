package com.vilicode.service;

import com.vilicode.bean.Book;
import com.vilicode.bean.Order;
import com.vilicode.bean.OrderItem;
import com.vilicode.bean.Page;

import java.util.List;

public interface OrderService {
    public boolean addOrder(Order order);
    public List<Order> queryOrderByUid(int uid);
    public Page queryOrdersByOstatus(int status,int pageNumber);
    public boolean updateOrderStatus(String oid,int ostatus);
    public boolean deleteOrderByOid(String oid);
    public boolean updateOrderPayType(String oid, Integer opaytype);
    public boolean updateOrderAddress(String oid, String orealname, String ophone, String oaddress);
    public boolean updateOrderComment(String oid, String ocomment, Integer orating);
}
