using { zproduct_northwindserviceSrv } from '../srv/service.cds';

annotate zproduct_northwindserviceSrv.Products with @UI.HeaderInfo: { TypeName: 'Product', TypeNamePlural: 'Products', Title: { Value: productId } };
annotate zproduct_northwindserviceSrv.Products with {
  ID @UI.Hidden @Common.Text: { $value: productId, ![@UI.TextArrangement]: #TextOnly }
};
annotate zproduct_northwindserviceSrv.Products with @UI.Identification: [{ Value: productId }];
annotate zproduct_northwindserviceSrv.Products with {
  supplier @Common.ValueList: {
    CollectionPath: 'Suppliers',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: supplier_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'supplierId'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'companyName'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'contactName'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'contactTitle'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'address'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'city'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'region'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'postalCode'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'country'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'phone'
      },
    ],
  }
};
annotate zproduct_northwindserviceSrv.Products with {
  category @Common.ValueList: {
    CollectionPath: 'Categories',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: category_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'categoryId'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'categoryName'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'description'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'picture'
      },
    ],
  }
};
annotate zproduct_northwindserviceSrv.Products with @UI.DataPoint #productName: {
  Value: productName,
  Title: 'Product Name',
};
annotate zproduct_northwindserviceSrv.Products with {
  productId @title: 'Product ID';
  productName @title: 'Product Name';
  quantityPerUnit @title: 'Quantity Per Unit';
  unitPrice @title: 'Unit Price';
  unitsInStock @title: 'Units In Stock';
  unitsOnOrder @title: 'Units On Order';
  reorderLevel @title: 'Reorder Level';
  discontinued @title: 'Discontinued'
};

annotate zproduct_northwindserviceSrv.Products with {
  unitPrice @Measures.ISOCurrency: Currency_code
};

annotate zproduct_northwindserviceSrv.Products with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: productId },
 { $Type: 'UI.DataField', Value: productName },
 { $Type: 'UI.DataField', Value: quantityPerUnit },
 { $Type: 'UI.DataField', Value: unitPrice },
 { $Type: 'UI.DataField', Value: unitsInStock },
 { $Type: 'UI.DataField', Value: unitsOnOrder },
 { $Type: 'UI.DataField', Value: reorderLevel },
 { $Type: 'UI.DataField', Value: discontinued },
    { $Type: 'UI.DataField', Label: 'Supplier', Value: supplier_ID },
    { $Type: 'UI.DataField', Label: 'Category', Value: category_ID }
];

annotate zproduct_northwindserviceSrv.Products with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: productId },
 { $Type: 'UI.DataField', Value: productName },
 { $Type: 'UI.DataField', Value: quantityPerUnit },
 { $Type: 'UI.DataField', Value: unitPrice },
 { $Type: 'UI.DataField', Value: unitsInStock },
 { $Type: 'UI.DataField', Value: unitsOnOrder },
 { $Type: 'UI.DataField', Value: reorderLevel },
 { $Type: 'UI.DataField', Value: discontinued },
    { $Type: 'UI.DataField', Label: 'Supplier', Value: supplier_ID },
    { $Type: 'UI.DataField', Label: 'Category', Value: category_ID }
  ]
};

annotate zproduct_northwindserviceSrv.Products with {
  supplier @Common.Text: { $value: supplier.supplierId, ![@UI.TextArrangement]: #TextOnly };
  category @Common.Text: { $value: category.categoryId, ![@UI.TextArrangement]: #TextOnly }
};

annotate zproduct_northwindserviceSrv.Products with {
  supplier @Common.Label: 'Supplier';
  category @Common.Label: 'Category'
};

annotate zproduct_northwindserviceSrv.Products with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#productName' }
];

annotate zproduct_northwindserviceSrv.Products with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate zproduct_northwindserviceSrv.Products with @UI.SelectionFields: [
  supplier_ID,
  category_ID
];

annotate zproduct_northwindserviceSrv.Suppliers with @UI.HeaderInfo: { TypeName: 'Supplier', TypeNamePlural: 'Suppliers', Title: { Value: supplierId } };
annotate zproduct_northwindserviceSrv.Suppliers with {
  ID @UI.Hidden @Common.Text: { $value: supplierId, ![@UI.TextArrangement]: #TextOnly }
};
annotate zproduct_northwindserviceSrv.Suppliers with @UI.Identification: [{ Value: supplierId }];
annotate zproduct_northwindserviceSrv.Suppliers with @UI.DataPoint #companyName: {
  Value: companyName,
  Title: 'Company Name',
};
annotate zproduct_northwindserviceSrv.Suppliers with {
  supplierId @title: 'Supplier ID';
  companyName @title: 'Company Name';
  contactName @title: 'Contact Name';
  contactTitle @title: 'Contact Title';
  address @title: 'Address';
  city @title: 'City';
  region @title: 'Region';
  postalCode @title: 'Postal Code';
  country @title: 'Country';
  phone @title: 'Phone'
};

annotate zproduct_northwindserviceSrv.Suppliers with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: supplierId },
 { $Type: 'UI.DataField', Value: companyName },
 { $Type: 'UI.DataField', Value: contactName },
 { $Type: 'UI.DataField', Value: contactTitle },
 { $Type: 'UI.DataField', Value: address },
 { $Type: 'UI.DataField', Value: city },
 { $Type: 'UI.DataField', Value: region },
 { $Type: 'UI.DataField', Value: postalCode },
 { $Type: 'UI.DataField', Value: country },
 { $Type: 'UI.DataField', Value: phone }
];

annotate zproduct_northwindserviceSrv.Suppliers with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: supplierId },
 { $Type: 'UI.DataField', Value: companyName },
 { $Type: 'UI.DataField', Value: contactName },
 { $Type: 'UI.DataField', Value: contactTitle },
 { $Type: 'UI.DataField', Value: address },
 { $Type: 'UI.DataField', Value: city },
 { $Type: 'UI.DataField', Value: region },
 { $Type: 'UI.DataField', Value: postalCode },
 { $Type: 'UI.DataField', Value: country },
 { $Type: 'UI.DataField', Value: phone }
  ]
};

annotate zproduct_northwindserviceSrv.Suppliers with {
  products @Common.Label: 'Products'
};

annotate zproduct_northwindserviceSrv.Suppliers with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#companyName' }
];

annotate zproduct_northwindserviceSrv.Suppliers with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate zproduct_northwindserviceSrv.Suppliers with @UI.SelectionFields: [
  supplierId
];

annotate zproduct_northwindserviceSrv.Categories with @UI.HeaderInfo: { TypeName: 'Category', TypeNamePlural: 'Categories', Title: { Value: categoryId } };
annotate zproduct_northwindserviceSrv.Categories with {
  ID @UI.Hidden @Common.Text: { $value: categoryId, ![@UI.TextArrangement]: #TextOnly }
};
annotate zproduct_northwindserviceSrv.Categories with @UI.Identification: [{ Value: categoryId }];
annotate zproduct_northwindserviceSrv.Categories with @UI.DataPoint #categoryName: {
  Value: categoryName,
  Title: 'Category Name',
};
annotate zproduct_northwindserviceSrv.Categories with {
  categoryId @title: 'Category ID';
  categoryName @title: 'Category Name';
  description @title: 'Description';
  picture @title: 'Picture'
};

annotate zproduct_northwindserviceSrv.Categories with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: categoryId },
 { $Type: 'UI.DataField', Value: categoryName },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: picture }
];

annotate zproduct_northwindserviceSrv.Categories with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: categoryId },
 { $Type: 'UI.DataField', Value: categoryName },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: picture }
  ]
};

annotate zproduct_northwindserviceSrv.Categories with {
  products @Common.Label: 'Products'
};

annotate zproduct_northwindserviceSrv.Categories with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#categoryName' }
];

annotate zproduct_northwindserviceSrv.Categories with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate zproduct_northwindserviceSrv.Categories with @UI.SelectionFields: [
  categoryId
];

