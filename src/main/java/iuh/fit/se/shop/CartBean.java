package iuh.fit.se.shop;

import java.util.*;

public class CartBean {
    private final List<CartItem> items = new ArrayList<>();
    private double orderTotal;

    public List<CartItem> getItems(){ return items; }
    public double getOrderTotal(){ return orderTotal; }

    public void add(String id, String desc, double price, int qty){
        CartItem ci = new CartItem();
        ci.setProductId(id); ci.setModelDescription(desc);
        ci.setUnitCost(price); ci.setQuantity(qty);
        items.add(ci); recalc();
    }
    public void update(int index, int qty){
        if(index>=0 && index<items.size()){ items.get(index).setQuantity(qty); recalc(); }
    }
    public void delete(int index){
        if(index>=0 && index<items.size()){ items.remove(index); recalc(); }
    }
    private void recalc(){ orderTotal = items.stream().mapToDouble(CartItem::getTotalCost).sum(); }
}
