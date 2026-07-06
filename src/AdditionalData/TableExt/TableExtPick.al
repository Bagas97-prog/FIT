tableextension 50206 "Additional data PICK" extends "Warehouse Activity Header"
{
    fields
    {
        field(50200; "SO No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50201; "Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50202; "Customer Name."; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50203; "Customer Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50204; "Customer Address 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50205; "Customer PO"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50206; "No Kendaraan"; text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50207; "Vehicle Type"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50208; "Container No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50209; "Seal No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50210; "Driver"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50211; "Memo No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50212; "BL No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50213; "Expeditions"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50214; "No WS"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50215; "SPPB No"; Code[50])
        {
            Caption = 'SPPB No';
            DataClassification = ToBeClassified;
            TableRelation = "SPPB Header"."SPPB No." where("WS No." = field("No WS"), "Already Picked" = const(false));
        }

    }

}