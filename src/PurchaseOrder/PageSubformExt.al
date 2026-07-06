pageextension 50225 "Purchase Order Subform IT" extends "Purchase Order Subform"
{
    actions
    {
        modify("Get Purch. Req. Lines")
        {
            trigger OnAfterAction()
            var
                PRLine: Record "Purchase Requisition Line";
                POLine: Record "Purchase Line";
                ItemUOM: Record "Item Unit of Measure";
                UOM: Record "Unit of Measure";
            begin
                POLine.Reset();
                POLine.SetRange("Document Type", Enum::"Purchase Document Type"::Order);
                POLine.SetRange("Document No.", Rec."Document No.");
                POLine.SetFilter("Purch. Req. Doc. No.", '<>%1', '');
                if POLine.FindSet() then begin
                    repeat
                        PRLine.Reset();
                        PRLine.SetRange("Document No.", POLine."Purch. Req. Doc. No.");
                        PRLine.SetRange("Line No.", POLine."Purch. Req. Line No.");
                        PRLine.SetFilter("Unit of Measure Code", '<>%1', '');
                        if PRLine.FindFirst() then begin
                            ItemUOM.Reset();
                            ItemUOM.SetRange("Item No.", PRLine."No.");
                            ItemUOM.SetRange(Code, PRLine."Unit of Measure Code");
                            if ItemUOM.FindFirst() then begin
                                POLine."Unit of Measure Code" := ItemUOM.Code;
                                POLine."Qty. per Unit of Measure" := ItemUOM."Qty. per Unit of Measure";
                                UOM.Reset();
                                UOM.SetRange(Code, ItemUOM.Code);
                                UOM.FindFirst();
                                POLine."Unit of Measure" := UOM.Description;
                                POLine.Modify();
                            end;
                        end;
                    until POLine.Next() = 0;
                end;
            end;
        }
    }
}