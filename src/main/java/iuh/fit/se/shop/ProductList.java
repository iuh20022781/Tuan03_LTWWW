package iuh.fit.se.shop;

import java.util.*;

public class ProductList {
    private static final List<Product> ds = new ArrayList<>();
    static {
        // dùng chung ảnh /assets/dienthoai.jpg
        add("P0001","Nokia Lumia","Màn sắc nét, pin tốt",9000,"assets/dienthoai.jpg");
        add("P0002","BlackBerry Passport","Phím cứng QWERTY",4800,"assets/dienthoai.jpg");
        add("P0003","Sony Xperia Z5","Chống nước, camera đẹp",5200,"assets/dienthoai.jpg");
    }
    private static void add(String id,String model,String des,double price,String img){
        Product p=new Product();
        p.setId(id); p.setModel(model); p.setDescription(des);
        p.setPrice(price); p.setImgURL(img); ds.add(p);
    }
    public static List<Product> all(){ return ds; }
}
