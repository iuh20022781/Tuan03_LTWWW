package iuh.fit.se.shop;

public class CartItem {
    private String productId, modelDescription;
    private int quantity;
    private double unitCost, totalCost;

    public String getProductId(){return productId;} public void setProductId(String v){productId=v;}
    public String getModelDescription(){return modelDescription;} public void setModelDescription(String v){modelDescription=v;}
    public int getQuantity(){return quantity;} public void setQuantity(int v){quantity=v; calc();}
    public double getUnitCost(){return unitCost;} public void setUnitCost(double v){unitCost=v; calc();}
    public double getTotalCost(){return totalCost;}
    private void calc(){ this.totalCost = unitCost * quantity; }
}
