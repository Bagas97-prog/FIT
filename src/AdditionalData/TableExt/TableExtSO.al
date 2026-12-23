tableextension 50205 "Additional data SO" extends "Sales Header"
{
    fields
    {
        field(50200; "No Kendaraan"; text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50201; "Vehicle Type"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50202; "Container No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50203; "Seal No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50204; "Driver"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50205; "Memo No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50206; "BL No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50207; "Expeditions"; Text[50]) { DataClassification = ToBeClassified; }
        // /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
        field(50208; "Transporter"; Code[20])
        {
            Caption = 'Transporter';
            TableRelation = Transporter;
        }
        field(50209; "Remark"; Text[250])
        {
            Caption = 'Remark';
            DataClassification = ToBeClassified;
        }
        // ---------------------------------------------------------------------------------------------------------------------------------
        field(50210; "PO Date Receive"; Date)
        {
            Caption = 'PO Date Receive';
            DataClassification = ToBeClassified;
        }
        field(50211; "Deadline Delivery Year"; Integer)
        {
            Caption = 'Deadline Delivery Year';
            DataClassification = ToBeClassified;
        }
        field(50212; "Deadline Delivery Month"; Option)
        {
            Caption = 'Deadline Delivery Month';
            DataClassification = ToBeClassified;
            OptionMembers = "-","Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec";
        }
        field(50213; "Deadline Delivery Date"; Date)
        {
            Caption = 'Deadline Delivery Date';
            DataClassification = ToBeClassified;
        }
        field(50214; "TENDER"; Text[200])
        {
            Caption = 'TENDER';
            DataClassification = ToBeClassified;
        }
        field(50215; "Shipping Billing Address"; Text[400])
        {
            Caption = 'Shipping Billing Address';
            DataClassification = ToBeClassified;
        }
        field(50216; "Warehouse Area"; Code[30])
        {
            Caption = 'Warehouse Area';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('WAREHOUSE AREA'));
        }
        field(50217; "No RPO"; Code[50])
        {
            Caption = 'No RPO';
            DataClassification = ToBeClassified;
        }

    }
}