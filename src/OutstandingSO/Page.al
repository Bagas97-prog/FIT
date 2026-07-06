page 50208 "Outstanding Sales Report"
{
    Caption = 'Outstanding Sales Report';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Outstanding SO";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Periode; Rec.Periode)
                {
                    ApplicationArea = All;
                }
                field(Category; Rec.Category)
                {
                    ApplicationArea = All;
                }
                field(Customer; Rec.Customer)
                {
                    ApplicationArea = All;
                }
                field("Sales Area"; Rec."Sales Area")
                {
                    ApplicationArea = All;
                }
                field("PIC Sales"; Rec."PIC Sales")
                {
                    ApplicationArea = All;
                }
                field("Blanket SO Date"; Rec."Blanket SO Date")
                {
                    ApplicationArea = All;
                }
                field("Blanket SO Number"; Rec."Blanket SO Number")
                {
                    ApplicationArea = All;
                }
                field("PO Date"; Rec."PO Date")
                {
                    ApplicationArea = All;
                }
                field(TERM; Rec.TERM)
                {
                    ApplicationArea = All;
                }
                field("PO No"; Rec."PO No")
                {
                    ApplicationArea = All;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                }
                field(Product; Rec.Product)
                {
                    ApplicationArea = All;
                }
                field("SKU Number"; Rec."SKU Number")
                {
                    ApplicationArea = All;
                }
                field("Desc Item"; Rec."Desc Item")
                {
                    ApplicationArea = All;
                }
                field("BSO Quantity"; Rec."BSO Quantity")
                {
                    ApplicationArea = All;
                }
                field("BSO Price"; Rec."BSO Price")
                {
                    ApplicationArea = All;
                }
                field("BSO Value"; Rec."BSO Value")
                {
                    ApplicationArea = All;
                }
                field("SO No"; Rec."SO No")
                {
                    ApplicationArea = All;
                }
                field("SO Quantity"; Rec."SO Quantity")
                {
                    ApplicationArea = All;
                }
                field("SO Value"; Rec."SO Value")
                {
                    ApplicationArea = All;
                }
                field("Outstanding SO Quantity"; Rec."Outstanding SO Quantity")
                {
                    ApplicationArea = All;
                }
                field("Outstanding SO Value"; Rec."Outstanding SO Value")
                {
                    ApplicationArea = All;
                }
                field("Close SO Quantity"; Rec."Close SO Quantity")
                {
                    ApplicationArea = All;
                }
                field("Close SO Value"; Rec."Close SO Value")
                {
                    ApplicationArea = All;
                }

                field("Qty Shipped not Invoiced"; Rec."Qty Shipped not Invoiced")
                {
                    ApplicationArea = All;
                }
                field("Amount Shipped not Invoiced"; Rec."Amount Shipped not Invoiced")
                {
                    ApplicationArea = All;
                }
                field("Sales Invoice No"; Rec."Sales Invoice No")
                {
                    ApplicationArea = All;
                }
                field("Sales Invoice Quantity"; Rec."Sales Invoice Quantity")
                {
                    ApplicationArea = All;
                }
                field(Discount; Rec.Discount)
                {
                    ApplicationArea = All;
                }
                field("Nett Sales"; Rec."Nett Sales")
                {
                    ApplicationArea = All;
                }
                field("Percentage of Delivery"; Rec."Percentage of Delivery")
                {
                    ApplicationArea = All;
                }
                field("Outstanding BSO Quantity"; Rec."Outstanding BSO Quantity")
                {
                    ApplicationArea = All;
                }
                field("Outstanding BSO Amount"; Rec."Outstanding BSO Amount")
                {
                    ApplicationArea = All;
                }
                field("Close BSO Quantity"; Rec."Close BSO Quantity")
                {
                    ApplicationArea = All;
                }
                field("Close BSO Amount"; Rec."Close BSO Amount")
                {
                    ApplicationArea = All;
                }
                // BSO2311000040 Buat Cek
                // field("Entry No."; Rec."Entry No.")
                //                 {
                //                     ApplicationArea = All;
                //                 }
                // field("SO Shipped Quantity"; Rec."SO Shipped Quantity")
                // {
                //     ApplicationArea = All;
                // }
                // field("SO Shipped Amount"; Rec."SO Shipped Amount")
                // {
                //     ApplicationArea = All;
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;
                Caption = 'Update Report';
                trigger OnAction();
                var
                    CU: Codeunit "Outstanding SO";
                begin
                    CU.Run();
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        GetData: Codeunit "Outstanding SO";
    begin
        GetData.Run();
    end;
}