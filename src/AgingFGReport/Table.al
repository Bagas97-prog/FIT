table 50208 "Stock & Aging FG Report"
{
    DataClassification = ToBeClassified;
    Permissions = tabledata "Stock & Aging FG Report" = rmid;
    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Entry No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(4; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            DataClassification = ToBeClassified;
        }
        field(5; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        // Ga kepake
        field(6; "Document Type"; Enum "Item Ledger Document Type")
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
        }
        field(7; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Posting Date';
        }
        field(8; "Age"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Age';
        }
        field(9; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
        }
        field(10; "Age < 1 Month"; Boolean)
        {
            Caption = '<1M';
            DataClassification = ToBeClassified;
        }
        field(11; "Age 1-3 Months"; Boolean)
        {
            Caption = '1-3M';
            DataClassification = ToBeClassified;
        }
        field(12; "Age 3-6 Months"; Boolean)
        {
            Caption = '3-6M';
            DataClassification = ToBeClassified;
        }

        field(13; "Age 6-9 Months"; Boolean)
        {
            Caption = '6-9M';
            DataClassification = ToBeClassified;
        }
        field(14; "Age >9 Months"; Boolean)
        {
            Caption = '>9M';
            DataClassification = ToBeClassified;
        }
        //  Ga kepake
        field(15; "Today Date"; Date)
        {
            Caption = 'Today Date';
            DataClassification = ToBeClassified;
        }
        //  Ga kepake
        field(16; "Using Date"; Date)
        {
            Caption = 'Using Date';
            DataClassification = ToBeClassified;
        }
        field(17; "Product Type"; Enum "Item Type")
        {
            Caption = 'Product Type';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Type where("No." = field("Item No.")));
        }
        field(18; "Item Category"; Code[20])
        {
            Caption = 'Item Category';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."Item Category Code" where("No." = field("Item No.")));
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
