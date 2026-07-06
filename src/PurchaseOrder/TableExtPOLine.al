tableextension 50215 "Purchase Line Ext" extends "Purchase Line"
{
    fields
    {
        field(50215; "BPR No."; Code[30])
        {
            Caption = 'BPR No.';
            DataClassification = ToBeClassified;
        }
        field(50216; "BPR Line No."; Integer)
        {
            Caption = 'BPR Line No.';
            DataClassification = ToBeClassified;
        }
    }
}