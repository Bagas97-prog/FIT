table 50211 "Inventory Listing Report"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; "Doc"; Text[2048])
        {
            Caption = 'Doc';
            DataClassification = ToBeClassified;
        }
        field(3; "SKU"; Code[50])
        {
            Caption = 'SKU';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get(SKU) then
                    Rec.Description := Item.Description
                else
                    Rec.Description := '';
            end;
        }
        field(4; "Description"; Text[200])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(5; "Location"; Code[50])
        {
            Caption = 'Location';
            DataClassification = ToBeClassified;
        }
        field(6; "Start Date"; Date)
        {
            Caption = 'Start Date';
            DataClassification = ToBeClassified;
        }
        field(7; "End Date"; Date)
        {
            Caption = 'End Date';
            DataClassification = ToBeClassified;
        }
        field(8; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(9; "Listing"; Decimal)
        {
            Caption = 'Listing';
            DataClassification = ToBeClassified;
        }
        field(10; "Expected Quantity"; Decimal)
        {
            Caption = 'Expected Quantity';
            DataClassification = ToBeClassified;
        }
        field(11; "Expected Listing"; Decimal)
        {
            Caption = 'Expected Value';
            DataClassification = ToBeClassified;
        }
        field(12; "Price"; Decimal)
        {
            Caption = 'Price';
            DataClassification = ToBeClassified;
        }
        field(13; "Expected Price"; Decimal)
        {
            Caption = 'Expected Price';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}