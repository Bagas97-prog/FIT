table 50212 "Mapping Discount"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; "Customer No"; Code[50])
        {
            Caption = 'Customer No';
            DataClassification = ToBeClassified;
            TableRelation = Customer."No.";
            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if "Customer No" <> '' then begin
                    Customer.Get("Customer No");
                    "Customer Name" := Customer.Name;
                end
                else
                    "Customer Name" := '';
            end;
        }
        field(3; "Customer Name"; Text[200])
        {
            Caption = 'Customer Name';
            DataClassification = ToBeClassified;
        }
        field(4; "Item No"; code[50])
        {
            Caption = 'Item No';
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if "Item No" <> '' then begin
                    Item.Get("Item No");
                    Description := Item.Description;
                end
                else
                    Description := '';
            end;
        }
        field(5; "Description"; text[300])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(6; "Discount Lv.3"; decimal)
        {
            Caption = 'Discount Lv.3';
            DataClassification = ToBeClassified;
        }
        field(7; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            DataClassification = ToBeClassified;
        }
        field(8; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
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