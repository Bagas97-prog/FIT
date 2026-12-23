pageextension 50224 "Sales Invoice Subform Ext IT" extends "Sales Invoice Subform"
{
    layout
    {
        addafter("Disc. Lv. 2 (%)")
        {
            field("Discount Program"; Rec."Disc. Lv. 3 Amount")
            {
                Caption = 'Discount Program';
                ApplicationArea = All;
                Editable = false;
            }
        }
    }

    // actions
    // {
    //     addafter(SelectMultiItems)
    //     {
    //         action(GenerateDiscount)
    //         {
    //             ApplicationArea = Basic, Suite;
    //             Caption = 'Discount % Level 3';
    //             Image = Discount;

    //             trigger OnAction()
    //             var
    //                 DiscMapping: Record "Mapping Discount";
    //                 SILine: Record "Sales Line";
    //                 SIHeader: Record "Sales Header";
    //             begin
    //                 SIHeader.Reset();
    //                 SIHeader.Get(SIHeader."Document Type"::Invoice, Rec."Document No.");
    //                 if SIHeader."Posting Date" = 0D then begin
    //                     Error('Please enter a Posting Date in the Sales Invoice Header before generating discounts.');
    //                     exit;
    //                 end;
    //                 SILine.Reset();
    //                 SILine.SetRange("Document Type", Rec."Document Type");
    //                 SILine.SetRange("Document No.", Rec."Document No.");
    //                 SILIne.SetRange(Type, SILine.Type::Item);
    //                 if SILine.FindSet() then begin
    //                     repeat
    //                         DiscMapping.Reset();
    //                         DiscMapping.SetRange("Customer No", SILine."Sell-to Customer No.");
    //                         DiscMapping.SetRange("Item No", SILine."No.");
    //                         DiscMapping.SetFilter("Starting Date", '<=%1', SIHeader."Posting Date");
    //                         DiscMapping.SetFilter("Ending Date", '>=%1', SIHeader."Posting Date");
    //                         if DiscMapping.FindFirst() then begin
    //                             SILine.validate("Discount Program", DiscMapping."Discount Lv.3");
    //                             SILine.Modify(true);
    //                         end;
    //                     until SILine.Next() = 0;
    //                 end;
    //             end;
    //         }
    //     }
    // }
}