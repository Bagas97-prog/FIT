page 50203 "SCM Report"
{
    Caption = 'SCM Report';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Sales Credit Memo Report";
    Editable = false;
    DeleteAllowed = false;
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("No. SCM"; Rec."No. SCM")
                {
                    ApplicationArea = All;
                }
                field("Customer No"; Rec."Customer No")
                {
                    ApplicationArea = All;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                }
                // START -------------------------------------------------------------------------------------------------------------
                field(Sales; Rec.Sales)
                {
                    ApplicationArea = All;
                }
                field("AREA Name"; Rec."AREA Name")
                {
                    ApplicationArea = All;
                }
                field("Sales Channel"; Rec."Sales Channel")
                {
                    ApplicationArea = All;
                }
                field("Distributor Type"; Rec."Distributor Type")
                {
                    ApplicationArea = All;
                }
                // END -------------------------------------------------------------------------------------------------------------
                field(NPWP; Rec.NPWP)
                {
                    ApplicationArea = All;
                }
                field("Terms Of Payment"; Rec."Terms Of Payment")
                {
                    ApplicationArea = All;
                }

                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'SKU Code';
                    ApplicationArea = All;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Caption = 'SKU Name';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Sales Quantity';
                    ApplicationArea = All;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Caption = 'Price List';
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    Caption = 'Sales Value';
                    ApplicationArea = All;
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    Caption = 'Discount %';
                    ApplicationArea = All;
                }
                field("Line Discount Amount"; Rec."Line Discount Amount")
                {
                    Caption = 'Total Discount';
                    ApplicationArea = All;
                }
                // field("VAT %"; Rec."VAT %")
                // {
                //     ApplicationArea = All;
                // }
                field("Nett Price"; Rec."Nett Price")
                {
                    ApplicationArea = All;
                }
                field("Nett Sales"; Rec."Nett Sales")
                {
                    ApplicationArea = All;
                }
                field("VAT Amount"; Rec."VAT Amount")
                {
                    Caption = 'PPN';
                    ApplicationArea = All;
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    Caption = 'COGS/Unit';
                    ApplicationArea = All;
                }
                field("COGS Amount"; Rec."COGS Amount")
                {
                    ApplicationArea = All;
                }

                field("External Doc. No."; Rec."External Doc. No.")
                {
                    ApplicationArea = All;
                }
                // field(Periode; Rec.Periode)
                // {
                //     ApplicationArea = All;
                // }
                field("Source Document"; Rec."Source Document 2")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                // field(Type; Rec.Type)
                // {
                //     ApplicationArea = All;
                // }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                }
                field(GetWorkDescription; Rec.GetWorkDescription())
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        SCMCI.Run();
    end;

    Var
        SCMCI: Codeunit "SCM Report";
        coba: Integer;
}