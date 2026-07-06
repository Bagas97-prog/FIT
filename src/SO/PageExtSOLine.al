pageextension 50219 "Sales Order Subform Ext" extends "Sales Order Subform"
{
    layout
    {
        addafter("Disc. Lv. 2 (%)")
        {
            field("Disc. Lv. 3 Amount"; Rec."Disc. Lv. 3 Amount")
            {
                ApplicationArea = All;
            }

        }
    }
    actions
    {
        addafter(SelectMultiItems)
        {
            action(GenerateDiscount)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Generate Discount Level 3';
                Image = Discount;

                trigger OnAction()
                var
                    DiscMapping: Record "Mapping Discount";
                    SOLine: Record "Sales Line";
                    SOHeader: Record "Sales Header";
                begin
                    message('Generating Discount Level 3, please wait...');
                    SOLine.Reset();
                    SOLine.SetRange("Document Type", Rec."Document Type");
                    SOLine.SetRange("Document No.", Rec."Document No.");
                    if SOLine.FindSet() then begin
                        repeat
                            DiscMapping.Reset();
                            SOHeader.Reset();
                            SOHeader.Get(SOHeader."Document Type"::Order, SOLine."Document No.");
                            DiscMapping.SetRange("Customer No", SOLine."Sell-to Customer No.");
                            DiscMapping.SetRange("Item No", SOLine."No.");
                            DiscMapping.SetFilter("Starting Date", '<=%1', SOHeader."Posting Date");
                            DiscMapping.SetFilter("Ending Date", '>=%1', SOHeader."Posting Date");
                            if DiscMapping.FindFirst() then begin
                                SOLine.validate("Disc. Lv. 3 Amount", DiscMapping."Discount Lv.3");
                                SOLine.Modify(true);
                            end;
                        until SOLine.Next() = 0;
                    end;
                end;
            }
        }
    }
}