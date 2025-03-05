using { CatalogService } from '../../srv/cat-service.cds';

////////////////////////////////////////////////////////////////////////////
//
//	Books List Page
//
annotate CatalogService.Books with @(UI : {
    SelectionFields: [
        ID
    ],
    LineItem: [
        {
            Value: ID,
            Label: '{i18n>Title}'
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'CatalogService.EntityContainer/actionSuccess',
            Label : 'Success',
            Inline : false
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'CatalogService.EntityContainer/actionTimeout',
            Label : 'Timeout',
            Inline : false,
        }
    ]
});
