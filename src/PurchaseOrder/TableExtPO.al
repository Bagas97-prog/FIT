tableextension 50209 "Additional data PO" extends "Purchase Header"
{
    fields
    {
        field(50200; "Remark"; Text[100])
        {
            Caption = 'Remark';
            DataClassification = ToBeClassified;
        }
    }

}