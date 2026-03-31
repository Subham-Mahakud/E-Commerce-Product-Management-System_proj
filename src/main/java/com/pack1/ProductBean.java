package com.pack1;

import java.io.Serializable;

public class ProductBean implements Serializable
{
	private String  productCode, productName, productCompany, productPrice, productQuantity;

	public ProductBean() {
		super();
	}

	public String getProductCode() {
		return productCode;
	}

	public void setProductCode(String productCode) {
		this.productCode = productCode;
	}

	public String getProductName() {
		return productName;
	}

	public void setProductName(String productName) {
		this.productName = productName;
	}

	public String getProductCompany() {
		return productCompany;
	}

	public void setProductCompany(String productCompany) {
		this.productCompany = productCompany;
	}

	public String getProductPrice() {
		return productPrice;
	}

	public void setProductPrice(String productPrice) {
		this.productPrice = productPrice;
	}

	public String getProductQuantity() {
		return productQuantity;
	}

	public void setProductQuantity(String productQuantity) {
		this.productQuantity = productQuantity;
	}

	@Override
	public String toString() {
		return "ProductBean [productCode=" + productCode + ", productName=" + productName + ", productCompany="
				+ productCompany + ", productPrice=" + productPrice + ", productQuantity=" + productQuantity + "]";
	}
	
	
}
