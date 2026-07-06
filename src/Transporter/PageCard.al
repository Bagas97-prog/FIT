page 50206 "Transporter Card"
{
    Caption = 'Transporter Card';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Transfer Shipment Line";

    layout
    {
        area(Content)
        {
            group("Shipment Description")
            {
                field("Document No."; Rec."Document No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Line No."; Rec."Line No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Customer; Rec.Customer)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("No SO"; Rec."No SO")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("No PO"; Rec."No PO")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Last Status"; Rec."Last Status")
                {
                    Editable = false;
                    ApplicationArea = All;
                }

            }
            part(PartName; "Transporter List")
            {
                SubPageLink = "Document No" = field("Document No."), "Line No" = field("Line No.");
            }
        }

    }
    actions
    {
        area(Processing)
        {
            action("Update Status")
            {
                ApplicationArea = all;
                Caption = ' Update Status';
                trigger OnAction()
                var
                    TranporterStatus: Record "Transporter Status Line";
                begin
                    TranporterStatus.Reset();
                    TranporterStatus.Setrange("Document No", Rec."Document No.");
                    TranporterStatus.Setrange("Line no", Rec."Line no.");
                    TranporterStatus.SetCurrentKey("Document No", "Line No", "Status Date");
                    TranporterStatus.SetAscending("Status Date", false);
                    if TranporterStatus.FindLast() then begin
                        rec."Last Status" := TranporterStatus.Status;
                    end
                    else begin
                        Message('There is no status progress on this shipment');
                    end;
                end;
            }
        }
    }


}