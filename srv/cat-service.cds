
service CatalogService {

  @readonly entity Books {
    key ID : Integer;
    title  : String;
  }

  action actionSuccess() returns Boolean;
  action actionTimeout(timeout : Integer) returns Boolean;
}
