using { zproduct_northwindservice as my } from '../db/schema.cds';

@path: '/service/zproduct_northwindservice'
@requires: 'authenticated-user'
service zproduct_northwindserviceSrv {
  @odata.draft.enabled
  entity Products as projection on my.Products;
  @odata.draft.enabled
  entity Suppliers as projection on my.Suppliers;
  @odata.draft.enabled
  entity Categories as projection on my.Categories;
}