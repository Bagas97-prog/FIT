table 50215 "Location Address"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Location Code"; code[20])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; integer)
        {
            Caption = 'Line No';
            DataClassification = ToBeClassified;
        }
        field(3; "Location Address"; text[350])
        {
            Caption = 'Location Address';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Location Code", "Line No")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Location Address")
        {
        }
    }
}