pageextension 50233 "Released Production Order Ext" extends "Released Production Order"
{
    layout
    {
        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
                SOLine: Record "Sales Line";
                ProdOrd: Record "Production Order";
            begin
                SOLine.Reset();
                SOLine.SetRange("Document No.", Rec."SO No.");
                SOLine.SetRange("Line No.", Rec."SO Line No.");
                if SOLine.FindFirst() then begin
                    ProdOrd.Reset();
                    ProdOrd.SetRange("SO No.", Rec."SO No.");
                    ProdOrd.SetRange("SO Line No.", Rec."SO Line No.");
                    if ProdOrd.FindSet() then begin
                        ProdOrd.CalcSums(Quantity);
                        SOLine."Remaining RPO Quantity" := SOLine.Quantity - ProdOrd.Quantity;
                        if SOLine."Remaining RPO Quantity" < 0 then Error('Remaining RPO Quantity tidak boleh kurang dari 0');
                        SOLine.Modify();
                    end;
                end;
            end;
        }
        addafter(Quantity)
        {
            field("SO No."; Rec."SO No.")
            {
                Editable = false;
                Caption = 'SO No.';
                ApplicationArea = All;
            }
            field("SO Line No."; Rec."SO Line No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
    actions
    {
        addbefore("Change &Status")
        {
            action(GetSalesOrder)
            {
                ApplicationArea = All;
                Caption = 'Get Sales Order';
                Image = GetSourceDoc;

                trigger OnAction()
                var
                    SOLine: Record "Sales Line";
                    ProdOrd: Record "Production Order";
                begin
                    SOLine.Reset();
                    SOLine.SetRange(Type, SOLine.Type::Item);
                    SOLine.SetRange("Document Type", SOLine."Document Type"::Order);
                    SOLine.SetRange("Status IT", SOLine."Status IT"::Released);
                    // SOLine.SetFilter("Remaining RPO Quantity", '>0');
                    SOLine.FindSet();
                    if page.RunModal(50234, SOLine) = Action::LookupOK then begin
                        Rec.Validate("Source No.", SOLine."No.");
                        Rec.Validate(Description, SOLine.Description);
                        Rec.Validate(Quantity, SOLine.Quantity);
                        Rec."SO No." := SOLine."Document No.";
                        Rec."SO Line No." := SOLine."Line No.";
                        ProdOrd.Reset();
                        ProdOrd.SetRange("SO No.", Rec."SO No.");
                        ProdOrd.SetRange("SO Line No.", Rec."SO Line No.");
                        if ProdOrd.FindSet() then begin
                            ProdOrd.CalcSums(Quantity);
                            SOLine."Remaining RPO Quantity" := SOLine.Quantity - ProdOrd.Quantity;
                            if SOLine."Remaining RPO Quantity" < 0 then Error('Remaining RPO Quantity tidak boleh kurang dari 0');
                            SOLine.Modify();
                        end;
                    end;
                end;
            }
        }
        addbefore("Change &Status_Promoted")
        {
            actionref(GetSalesOrder_Promoted; GetSalesOrder)
            {
            }
        }
    }
}