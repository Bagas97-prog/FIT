page 50205 "Transporter Status"
{
    Caption = 'Transporter Status';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Transfer Shipment Line";
    SourceTableView = where("No SO" = filter(<> ''));
    CardPageId = "Transporter Card";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field(Customer; Rec.Customer)
                {
                    ApplicationArea = All;
                }

                field("No SO"; Rec."No SO")
                {
                    ApplicationArea = All;
                }
                field("No PO"; Rec."No PO")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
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
                field("Last Status"; Rec."Last Status")
                {
                    ApplicationArea = All;
                }

            }
        }
    }
}