table 50204 "Outstanding SO"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        // BSO Line
        field(2; "Blanket SO Number"; Code[20])
        {
            Caption = 'Blanket SO Number';
            DataClassification = ToBeClassified;
        }
        field(5; "BSO Quantity"; Decimal)
        {
            Caption = 'BSO Quantity';
            DataClassification = ToBeClassified;
        }
        field(6; "BSO Price"; Decimal)
        {
            Caption = 'BSO Price';
            DataClassification = ToBeClassified;
        }
        field(7; "BSO Value"; Decimal)
        {
            Caption = 'BSO Value';
            DataClassification = ToBeClassified;
        }
        field(9; "Outstanding BSO Quantity"; Decimal)
        {
            Caption = 'Outstanding BSO Quantity';
            DataClassification = ToBeClassified;
        }
        field(10; "Outstanding BSO Amount"; Decimal)
        {
            Caption = 'Outstanding BSO Amount';
            DataClassification = ToBeClassified;
        }
        field(11; "Close BSO Quantity"; Decimal)
        {
            Caption = 'Close BSO Quantity';
            DataClassification = ToBeClassified;
        }
        field(12; "Close BSO Amount"; Decimal)
        {
            Caption = 'Close BSO Amount';
            DataClassification = ToBeClassified;
        }
        // Dimension Set Entry
        field(13; "Category"; text[50])
        {
            Caption = 'Category';
            DataClassification = ToBeClassified;
        }
        field(14; "Sales Area"; text[50])
        {
            Caption = 'Sales Area';
            DataClassification = ToBeClassified;
        }
        field(15; "PIC Sales"; text[50])
        {
            Caption = 'PIC Sales';
            DataClassification = ToBeClassified;
        }
        field(16; "Brand"; text[50])
        {
            Caption = 'Brand';
            DataClassification = ToBeClassified;
        }
        field(17; "Product"; text[50])
        {
            Caption = 'Product';
            DataClassification = ToBeClassified;
        }
        // Sales Header
        field(18; "Customer"; text[100])
        {
            Caption = 'Customer';
            DataClassification = ToBeClassified;
        }
        field(19; "Blanket SO Date"; Date)
        {
            Caption = 'Blanket SO Date';
            DataClassification = ToBeClassified;
        }
        field(20; "PO Date"; Date)
        {
            Caption = 'PO Date';
            DataClassification = ToBeClassified;
        }
        field(21; "TERM"; code[10])
        {
            Caption = 'TERM';
            DataClassification = ToBeClassified;
        }
        field(22; "PO No"; Code[35])
        {
            Caption = 'PO No';
            DataClassification = ToBeClassified;
        }
        // SO Line

        field(3; "SKU Number"; Code[20])
        {
            Caption = 'SKU Number';
            DataClassification = ToBeClassified;
        }
        field(4; "Desc Item"; Text[100])
        {
            Caption = 'Desc Item';
            DataClassification = ToBeClassified;
        }
        field(8; "Percentage of Delivery"; Text[5])
        {
            Caption = 'Percentage of Delivery';
            DataClassification = ToBeClassified;
        }
        field(23; "SO No"; Code[20])
        {
            Caption = 'SO No';
            DataClassification = ToBeClassified;
        }
        field(24; "SO Quantity"; Decimal)
        {
            Caption = 'SO Quantity';
            DataClassification = ToBeClassified;
        }
        field(25; "SO Value"; Decimal)
        {
            Caption = 'SO Value';
            DataClassification = ToBeClassified;
        }
        field(26; "Outstanding SO Quantity"; Decimal)
        {
            Caption = 'Outstanding SO Quantity';
            DataClassification = ToBeClassified;
        }
        field(27; "Outstanding SO Value"; Decimal)
        {
            Caption = 'Outstanding SO Value';
            DataClassification = ToBeClassified;
        }
        field(28; "SO Shipped Quantity"; Decimal)
        {
            Caption = 'SO Shipped Quantity';
            DataClassification = ToBeClassified;
        }
        field(29; "SO Shipped Amount"; Decimal)
        {
            Caption = 'SO Shipped Amount';
            DataClassification = ToBeClassified;
        }
        field(31; "Sales Invoice No"; Text[2048])
        {
            Caption = 'Sales Invoice No';
            DataClassification = ToBeClassified;
        }
        field(32; "Qty Shipped not Invoiced"; Decimal)
        {
            Caption = 'Qty Shipped not Invoiced';
            DataClassification = ToBeClassified;
        }
        field(33; "Amount Shipped not Invoiced"; Decimal)
        {
            Caption = 'Amount Shipped not Invoiced';
            DataClassification = ToBeClassified;
        }
        field(34; "Sales Invoice Quantity"; Decimal)
        {
            Caption = 'Sales Invoice Quantity';
            DataClassification = ToBeClassified;
        }
        field(35; "Discount"; Decimal)
        {
            Caption = 'Discount';
            DataClassification = ToBeClassified;
        }
        field(36; "Nett Sales"; Decimal)
        {
            Caption = 'Nett Sales';
            DataClassification = ToBeClassified;
        }
        field(37; "Periode"; text[10])
        {
            Caption = 'Periode';
            DataClassification = ToBeClassified;
        }
        field(30; "Close SO Quantity"; Decimal)
        {
            Caption = 'Close SO Quantity';
            DataClassification = ToBeClassified;
        }
        field(38; "Close SO Value"; Decimal)
        {
            Caption = 'Close SO Value';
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