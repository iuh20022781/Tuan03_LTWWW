package iuh.fit.se.shop;

public class Product {
    private String id, model, description, imgURL;
    private double price;

    public String getId(){return id;} public void setId(String v){id=v;}
    public String getModel(){return model;} public void setModel(String v){model=v;}
    public String getDescription(){return description;} public void setDescription(String v){description=v;}
    public String getImgURL(){return imgURL;} public void setImgURL(String v){imgURL=v;}
    public double getPrice(){return price;} public void setPrice(double v){price=v;}
}
