tableextension 50220 "Location Ext" extends Location
{
    fields
    {
        field(50200; "Warehouse Area"; Code[30])
        {
            Caption = 'Warehouse Area';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('WAREHOUSE AREA'));
        }
    }

}