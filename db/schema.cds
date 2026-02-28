namespace zproduct_northwindservice;
using { cuid, Currency } from '@sap/cds/common';

@assert.unique: { productId: [productId] }
entity Products : cuid {
  productId: Integer @mandatory;
  productName: String(40);
  quantityPerUnit: String(20);
  unitPrice: Decimal(19,4);
  Currency: Currency;
  unitsInStock: Integer;
  unitsOnOrder: Integer;
  reorderLevel: Integer;
  discontinued: Boolean;
  supplier: Association to Suppliers;
  category: Association to Categories;
}

@assert.unique: { supplierId: [supplierId] }
entity Suppliers : cuid {
  supplierId: Integer @mandatory;
  companyName: String(40);
  contactName: String(30);
  contactTitle: String(30);
  address: String(60);
  city: String(15);
  region: String(15);
  postalCode: String(10);
  country: String(15);
  phone: String(24);
  products: Association to many Products on products.supplier = $self;
}

@assert.unique: { categoryId: [categoryId] }
entity Categories : cuid {
  categoryId: Integer @mandatory;
  categoryName: String(15);
  description: String(200);
  picture: String(100);
  products: Association to many Products on products.category = $self;
}

