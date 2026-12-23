page 50201 "TO IN-TRANSIT"
{
    Caption = 'TO IN-TRANSIT';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Transfer Line";
    SourceTableView = where("Qty. in Transit" = filter(> 0));
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Document No."; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ApplicationArea = All;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    Caption = 'TO Date';
                    ApplicationArea = All;
                }
                field("No SO"; Rec."No SO")
                {
                    Caption = 'No SO';
                    ApplicationArea = All;
                }
                field(TOP; Rec.TOP)
                {
                    Caption = 'TOP';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item SKU';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                }
                field("Qty. in Transit (Base)"; Rec."Qty. in Transit (Base)")
                {
                    Caption = 'Quantity';
                    ApplicationArea = All;
                }
                field("Inventory Value"; Rec."Inventory Value")
                {
                    Caption = 'Inventory Value';
                    ApplicationArea = All;
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}