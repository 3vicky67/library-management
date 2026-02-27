@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZCIT_BOOK'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_CIT_BOOK
  provider contract transactional_query
  as projection on ZR_CIT_BOOK
  association [1..1] to ZR_CIT_BOOK as _BaseEntity on $projection.BookUUID = _BaseEntity.BookUUID
{
  key BookUUID,
  Title,
  Author,
  Category,
  
  /* --- NEW FIELDS ADDED HERE --- */
  PublishYear,
  Status,
  BorrowerName,
  BorrowDate,
  Email,
  MobileNumber,
  City,
  State,
  AddressLine,
  /* ----------------------------- */
  
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
  @Semantics: {
    user.localInstanceLastChangedBy: true
  }
  LastChangedBy,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LastChangedAt,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
