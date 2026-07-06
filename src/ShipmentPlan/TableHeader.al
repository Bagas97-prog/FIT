table 50206 "Shipment Plan Head"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Plan No."; Code[20])
        {
            Caption = 'Plan No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Month"; Option)
        {
            Caption = 'Month';
            DataClassification = ToBeClassified;
            OptionMembers = " ",January,February,March,April,May,June,July,August,September,October,November,December;
        }
        field(3; "Year"; Integer)
        {
            Caption = 'Year';
            DataClassification = ToBeClassified;
        }
        field(4; "Week"; Option)
        {
            Caption = 'Week';
            DataClassification = ToBeClassified;
            OptionMembers = "Week 1","Week 2","Week 3","Week 4";
        }

    }

    keys
    {
        key(PK; "Plan No.")
        {
            Clustered = true;
        }
    }

}