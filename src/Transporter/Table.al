table 50205 "Transporter Status Line"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No"; Code[20])
        {
            Caption = 'Document No';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'Line No';
            DataClassification = ToBeClassified;
        }
        field(3; "Status Line No"; Integer)
        {
            Caption = 'Status Line No';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(4; "Status Date"; Date)
        {
            Caption = 'Status Date';
            DataClassification = ToBeClassified;

        }
        field(5; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = " ","Shipment plan","Loading Process","Loading Done","Sailing","Dooring Process","Dooring Finished";
        }
    }

    keys
    {
        key(PK; "Document No", "Line No", "Status Line No")
        {
            Clustered = true;
        }
    }

}