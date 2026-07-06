table 50203 Transporter
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Transporter Code"; Code[50])
        {
            Caption = 'Transporter Code';
            DataClassification = ToBeClassified;
        }
        // Useless Field------------------------------------------------------------------------------------------------------------
        field(2; "PIC"; Text[100])
        {
            Caption = 'PIC';
            DataClassification = ToBeClassified;
        }
        field(3; "Contact"; Text[20])
        {
            Caption = 'Contact';
            DataClassification = ToBeClassified;
        }
        field(4; "Address"; Text[200])
        {
            Caption = 'Address';
            DataClassification = ToBeClassified;
        }
        // Useless Field-------------------------------------------------------------------------------------------------------------
        field(5; "Customer No"; Code[20])
        {
            Caption = 'Customer No';
            DataClassification = ToBeClassified;
        }
        field(6; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            DataClassification = ToBeClassified;
        }
        field(7; "SO No"; Code[20])
        {
            Caption = 'SO No';
            DataClassification = ToBeClassified;
        }
        field(8; "PO No"; Code[35])
        {
            Caption = 'PO No';
            DataClassification = ToBeClassified;
        }
        field(9; "TERMS"; Code[10])
        {
            Caption = 'TERMS';
            DataClassification = ToBeClassified;
        }
        field(10; "SKU"; Code[20])
        {
            Caption = 'SKU';
            DataClassification = ToBeClassified;
        }
        field(11; "Product"; Text[100])
        {
            Caption = 'Product';
            DataClassification = ToBeClassified;
        }



    }

    keys
    {
        key(PK; "Transporter Code")
        {
            Clustered = true;
        }
    }

}