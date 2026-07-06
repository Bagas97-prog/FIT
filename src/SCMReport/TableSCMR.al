table 50202 "Sales Credit Memo Report"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Source Document"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "No. SCM"; Code[20])
        {
            Caption = 'No. SCM';
            DataClassification = ToBeClassified;
        }
        field(5; "Periode"; Text[5])
        {
            Caption = 'Periode';
            DataClassification = ToBeClassified;
        }
        field(6; "Customer Name"; Text[200])
        {
            Caption = 'Customer Name';
            DataClassification = ToBeClassified;
        }
        field(7; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(8; "External Doc. No."; Code[35])
        {
            Caption = 'External Doc. No.';
            DataClassification = ToBeClassified;
        }
        field(9; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            DataClassification = ToBeClassified;
        }
        // HAPUS INI NANTI--------------------------------------------------------------------------------------------------------
        field(10; "Type"; Enum "Sales Line Type")
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }
        field(11; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(12; "Source Document 2"; Text[100])
        {
            Caption = 'Source Document';
            DataClassification = ToBeClassified;
        }
        // Tambahan Baru ---------------------------------------------------------------------------------------------------------

        field(13; "Customer No"; Code[20])
        {
            Caption = 'Customer No';
            DataClassification = ToBeClassified;
        }
        field(14; "NPWP"; Text[20])
        {
            Caption = 'NPWP';
            DataClassification = ToBeClassified;
        }
        field(15; "Address"; Text[100])
        {
            Caption = 'Address';
            DataClassification = ToBeClassified;
        }
        field(16; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(17; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = ToBeClassified;
        }
        field(18; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            DataClassification = ToBeClassified;
        }
        field(19; "VAT %"; Decimal)
        {
            Caption = 'VAT %';
            DataClassification = ToBeClassified;
        }
        field(20; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %';
            DataClassification = ToBeClassified;
        }
        field(21; "Line Discount Amount"; Decimal)
        {
            Caption = 'Line Discount Amount';
            DataClassification = ToBeClassified;
        }
        field(22; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(24; "Amount Including VAT"; Decimal)
        {
            Caption = 'Amount Including VAT';
            DataClassification = ToBeClassified;
        }
        field(25; "VAT Amount"; Decimal)
        {
            Caption = 'VAT Amount';
            DataClassification = ToBeClassified;
        }
        field(26; "Terms Of Payment"; Code[20])
        {
            Caption = 'Terms Of Payment';
            DataClassification = ToBeClassified;
        }
        field(27; "COGS Amount"; Decimal)
        {
            Caption = 'COGS Amount';
            DataClassification = ToBeClassified;
        }
        field(28; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            DataClassification = ToBeClassified;
        }
        field(29; "Distributor Type"; Text[20])
        {
            Caption = 'Distributor Type';
            DataClassification = ToBeClassified;
        }
        field(30; "Sales"; Text[100])
        {
            Caption = 'Sales';
            DataClassification = ToBeClassified;
        }
        field(31; "AREA Name"; Text[100])
        {
            Caption = 'AREA Name';
            DataClassification = ToBeClassified;
        }
        field(32; "Sales Channel"; Text[100])
        {
            Caption = 'Sales Channel';
            DataClassification = ToBeClassified;
        }
        field(33; "Discount %"; Decimal)
        {
            Caption = 'Discount %';
            DataClassification = ToBeClassified;
        }
        field(34; "Nett Sales"; Decimal)
        {
            Caption = 'Nett Sales';
            DataClassification = ToBeClassified;
        }
        field(35; "Nett Price"; Decimal)
        {
            Caption = 'Nett Price';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    procedure GetWorkDescription(): Text
    var
        SCMH: Record "Sales Cr.Memo Header";
    begin
        SCMH.Reset();
        SCMH.SetRange("No.", Rec."No. SCM");
        if SCMH.FindFirst() then begin
            exit(SCMH.GetWorkDescription());
        end;
    end;
}