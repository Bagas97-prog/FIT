tableextension 50221 "Production Order Ext" extends "Production Order"
{
    fields
    {
        field(50200; "SO No."; Code[50])
        {
            Caption = 'SO No.';
            DataClassification = ToBeClassified;
        }
        field(50201; "SO Line No."; Integer)
        {
            Caption = 'SO Line No.';
            DataClassification = ToBeClassified;
        }
    }
}