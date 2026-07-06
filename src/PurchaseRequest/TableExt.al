tableextension 50216 "Purchase Requisition Header" extends "Purchase Requisition Header"
{
    fields
    {
        field(50200; "Warehouse Loading"; Text[200])
        {
            Caption = 'Warehouse Loading';
            DataClassification = ToBeClassified;

            TableRelation = Location.Address;

            ValidateTableRelation = false;
        }
        field(50201; "Delivery Address"; Text[200])
        {
            Caption = 'Delivery Address';
            DataClassification = ToBeClassified;

            TableRelation = Customer.Address;

            ValidateTableRelation = false;
        }

    }

}