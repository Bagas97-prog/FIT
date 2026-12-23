table 50214 "SPPB Lines"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[30])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(3; "WS No"; Code[35])
        {
            Caption = 'WS No';
            DataClassification = ToBeClassified;
        }
        field(4; "WS Line No"; Integer)
        {
            Caption = 'WS Line No';
            DataClassification = ToBeClassified;
        }
        field(5; "Item No."; Code[50])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(6; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(7; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(8; "Quantity Pick"; Decimal)
        {
            Caption = 'Quantity Pick';
            DataClassification = ToBeClassified;
        }
        field(9; "Description 2"; Text[100])
        {
            Caption = 'Description 2';
            DataClassification = ToBeClassified;
        }
        field(10; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
        }
        field(11; "Source Document"; Enum "Warehouse Activity Source Document")
        {
            Caption = 'Source Document';
            DataClassification = ToBeClassified;
        }
        field(12; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = ToBeClassified;
        }
        field(13; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "No.", "Line No.")
        {
            Clustered = true;
        }
    }
}