pageextension 50219 "Sales Order Subform Ext" extends "Sales Order Subform"
{
    layout
    {
        addafter("Disc. Lv. 2 (%)")
        {
            field("Discount Program"; Rec."Disc. Lv. 3 Amount")
            {
                ApplicationArea = All;
                Caption = 'Discount Program';
            }
        }
        addafter(Quantity)
        {
            // field("Remaining Quantity GIT"; Rec."Remaining Quantity GIT")
            // {
            //     Editable = false;
            //     ApplicationArea = All;
            // }

            field(RemainingBSOQuantity; RemainingBSOQuantity)
            {
                Caption = 'Remaining BSO Quantity';
                ApplicationArea = All;
                Editable = false;
            }
            field("Remaining RPO Quantity"; Rec."Remaining RPO Quantity")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
                ProdOrd: Record "Production Order";
                GenCodeUnitIT: Codeunit "General Codeunit IT";
            begin
                SOLine.Reset();
                BSOLine.Reset();
                SOLine.SetRange("Document Type", Enum::"Sales Document Type"::Order);
                SOLine.SetRange("Blanket Order No.", Rec."Blanket Order No.");
                SOLine.SetRange("Blanket Order Line No.", Rec."Blanket Order Line No.");
                SOLine.CalcSums(Quantity);
                BSOLine.SetRange("Document Type", Enum::"Sales Document Type"::"Blanket Order");
                BSOLine.SetRange("Document No.", Rec."Blanket Order No.");
                BSOLIne.SetRange("Line No.", Rec."Blanket Order Line No.");
                if BSOLine.FindFirst() then begin
                    Message('Quantity SO %1 Quantity BSO %2', SOLine.Quantity, BSOLine.Quantity);
                    if SOLine.Quantity > BSOLine.Quantity then Error('Quantity tidak boleh melebihin BSO');
                    RemainingBSOQuantity := (RemainingBSOQuantity + xRec.Quantity) - Rec.Quantity;
                end;
                ProdOrd.Reset();
                ProdOrd.SetRange("SO No.", Rec."Document No.");
                ProdOrd.SetRange("SO Line No.", Rec."Line No.");
                if ProdOrd.FindSet() then begin
                    ProdOrd.CalcSums(Quantity);
                    Rec."Remaining RPO Quantity" := Rec.Quantity - ProdOrd.Quantity;
                end;
                // if GenCodeUnitIT.CalculateRemainingGit(Rec, false, '', 0, 0, 0) < 0 then
                //     error('SO Quantity tidak boleh kurang dari GIT Quantity. Quantity sebelumnya');
            end;
        }
        modify("Location Code")
        {
            trigger OnLookup(var Text: Text): Boolean
            var
                Location: Record Location;
                SOHead: Record "Sales Header";
            begin
                if SOHead.Get(Rec."Document Type", Rec."Document No.") then begin
                    if SOHead."Warehouse Area" <> '' then
                        Location.SetRange("Warehouse Area", SOHead."Warehouse Area");

                    if Page.RunModal(Page::"Location List", Location) = Action::LookupOK then begin
                        Text := Location.Code;
                        exit(true);
                    end;
                end;

                exit(false);
            end;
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
                    SOHeader.Reset();
                    SOHeader.Get(SOHeader."Document Type"::Order, Rec."Document No.");
                    if soheader."Posting Date" = 0D then begin
                        Error('Please enter a Posting Date in the Sales Order Header before generating discounts.');
                        exit;
                    end;
                    SOLine.Reset();
                    SOLine.SetRange("Document Type", Rec."Document Type");
                    SOLine.SetRange("Document No.", Rec."Document No.");
                    if SOLine.FindSet() then begin
                        repeat
                            DiscMapping.Reset();
                            DiscMapping.SetRange("Customer No", SOLine."Sell-to Customer No.");
                            DiscMapping.SetRange("Item No", SOLine."No.");
                            DiscMapping.SetFilter("Starting Date", '<=%1', SOHeader."Posting Date");
                            DiscMapping.SetFilter("Ending Date", '>=%1', SOHeader."Posting Date");
                            if DiscMapping.FindFirst() then begin
                                message('Updating Line No. %1 with Discount %2 per quantity Level 3 Amount: %3', SOLine."Line No.", DiscMapping."Discount Lv.3", SOLine."Disc. Lv. 3 Amount");
                                SOLine.validate("Disc. Lv. 3 Amount", (DiscMapping."Discount Lv.3" * SOLine.Quantity));
                                SOLine.Modify(true);
                            end;
                        until SOLine.Next() = 0;
                    end;
                end;
            }
        }
    }
    var
        RemainingBSOQuantity: Decimal;
        BSOLine: Record "Sales Line";
        SOLine: Record "Sales Line";

    trigger OnAfterGetRecord()
    begin
        SOLine.Reset();
        BSOLine.Reset();
        RemainingBSOQuantity := 0;
        SOLine.SetRange("Document Type", Enum::"Sales Document Type"::Order);
        SOLine.SetRange("Blanket Order No.", Rec."Blanket Order No.");
        SOLine.SetRange("Blanket Order Line No.", Rec."Blanket Order Line No.");
        SOLine.CalcSums(Quantity);
        BSOLine.SetRange("Document Type", Enum::"Sales Document Type"::"Blanket Order");
        BSOLine.SetRange("Document No.", Rec."Blanket Order No.");
        BSOLIne.SetRange("Line No.", Rec."Blanket Order Line No.");
        if BSOLine.FindFirst() then begin
            RemainingBSOQuantity := BSOLine.Quantity - SOLine.Quantity;
        end;
    end;

    // trigger OnDeleteRecord(): Boolean
    // begin
    //     if Rec.Quantity - (Rec."Remaining Quantity GIT" - Rec."Quantity Shipped") > 0 then
    //         Error('SO %1, Line %2 tidak dapat dihapus: Ada %3 quantity di GIT yang belum di proses', Rec."Document No.", Rec."Line No.", (Rec.Quantity - (Rec."Remaining Quantity GIT" + Rec."Quantity Shipped")));
    // end;
}