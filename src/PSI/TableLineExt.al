tableextension 50218 "Sales Invoice Line Ext" extends "Sales Invoice Line"
{
    fields
    {
        field(50204; "Discount Program"; Decimal)
        {
            Caption = 'Discount Program';
            DataClassification = ToBeClassified;
        }
    }

}