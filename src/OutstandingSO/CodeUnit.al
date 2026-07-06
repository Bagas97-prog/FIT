codeunit 50203 "Outstanding SO"
{
    trigger OnRun();
    begin
        Message('code jalan');
        saleline();
        Message('code selesai');
    end;

    var
        SalHead: Record "Sales Header";
        BSOLine: Record "Sales Line";
        SOLine: Record "Sales Line";
        OutBSO: Record "Outstanding SO";
        PK: Integer;
        DSE: Record "Dimension Set Entry";
        DimVal: Record "Dimension Value";
        SalShip: Record "Sales Shipment Line";
        SalInv: Record "Sales Invoice Line";
        monthNumber: Integer;

    procedure saleline()
    begin
        OutBSO.DeleteAll();
        SOLine.Reset();
        SOLine.SetRange("Document Type", Enum::"Sales Document Type"::Order);
        if SOLine.FindSet() then begin
            repeat
                OutBSO.Init();
                PK := PK + 1;
                OutBSO."Entry No." := PK;
                OutBSO."SKU Number" := SOLine."No.";
                OutBSO."Desc Item" := SOLine.Description;
                OutBSO."SO No" := SOLine."Document No.";
                OutBSO."SO Quantity" := SOLine.Quantity;
                OutBSO."SO Value" := SOLine."Amount Including VAT";
                OutBSO."Outstanding SO Quantity" := SOLine."Outstanding Quantity";
                OutBSO."Outstanding SO Value" := SOLine."Outstanding Amount";
                SalShip.Reset();
                SalShip.SetRange("Order No.", SOLine."Document No.");
                SalShip.SetRange("Order Line No.", SOLine."Line No.");
                OutBSO."SO Shipped Quantity" := 0;
                if SalShip.FindSet() then begin
                    repeat
                        OutBSO."SO Shipped Quantity" := OutBSO."SO Shipped Quantity" + SalShip.Quantity;
                    until SalShip.Next() = 0;
                end;
                OutBSO."SO Shipped Amount" := OutBSO."SO Shipped Quantity" * SOLine."Unit Price";
                // OutBSO."Outstanding SO Quantity" := SOLine.Quantity - OutBSO."SO Shipped Quantity";
                if OutBSO."SO Shipped Quantity" = OutBSO."SO Quantity" then begin
                    OutBSO."Percentage of Delivery" := '100%';
                end
                else begin
                    OutBSO."Percentage of Delivery" := Format(Round((OutBSO."SO Shipped Quantity" / (OutBSO."SO Quantity" / 100)), 1, '=')) + '%';
                end;
                // Coba
                DSE.Reset();
                DSE.SetRange("Dimension Set ID", SOLine."Dimension Set ID");
                DSE.SetRange("Dimension Code", 'SEGMENTATION');
                if DSE.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", DSE."Dimension Code");
                    DimVal.SetRange(Code, DSE."Dimension Value Code");
                    DimVal.FindFirst();
                    OutBSO.Category := DimVal.Name;
                end;
                DSE.Reset();
                DSE.SetRange("Dimension Set ID", SOLine."Dimension Set ID");
                DSE.SetRange("Dimension Code", 'AREA');
                if DSE.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", DSE."Dimension Code");
                    DimVal.SetRange(Code, DSE."Dimension Value Code");
                    DimVal.FindFirst();
                    OutBSO."Sales Area" := DimVal.Name;
                end;
                DSE.Reset();
                DSE.SetRange("Dimension Set ID", SOLine."Dimension Set ID");
                DSE.SetRange("Dimension Code", 'SALESMAN');
                if DSE.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", DSE."Dimension Code");
                    DimVal.SetRange(Code, DSE."Dimension Value Code");
                    DimVal.FindFirst();
                    OutBSO."PIC Sales" := DimVal.Name;
                end;
                DSE.Reset();
                DSE.SetRange("Dimension Set ID", SOLine."Dimension Set ID");
                DSE.SetRange("Dimension Code", 'BRAND');
                if DSE.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", DSE."Dimension Code");
                    DimVal.SetRange(Code, DSE."Dimension Value Code");
                    DimVal.FindFirst();
                    OutBSO.Brand := DimVal.Name;
                end;
                DSE.Reset();
                DSE.SetRange("Dimension Set ID", SOLine."Dimension Set ID");
                DSE.SetRange("Dimension Code", 'PRODUCT');
                if DSE.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", DSE."Dimension Code");
                    DimVal.SetRange(Code, DSE."Dimension Value Code");
                    DimVal.FindFirst();
                    OutBSO.Product := DimVal.Name;
                end;
                // Coba
                SalHead.Reset();
                SalHead.SetRange("No.", SOLine."Document No.");
                if SalHead.FindFirst() then begin
                    monthNumber := 0;
                    OutBSO.Customer := SalHead."Sell-to Customer Name";
                    OutBSO."Blanket SO Date" := SalHead."Document Date";
                    OutBSO."PO Date" := SalHead."Order Date";
                    OutBSO.TERM := SalHead."Payment Terms Code";
                    OutBSO."PO No" := SalHead."External Document No.";
                    if SalHead."Posting Date" <> 0D then begin
                        monthNumber := Date2DMY(SalHead."Posting Date", 2);
                        case monthNumber of
                            1:
                                OutBSO.Periode := 'January';
                            2:
                                OutBSO.Periode := 'February';
                            3:
                                OutBSO.Periode := 'March';
                            4:
                                OutBSO.Periode := 'April';
                            5:
                                OutBSO.Periode := 'May';
                            6:
                                OutBSO.Periode := 'June';
                            7:
                                OutBSO.Periode := 'July';
                            8:
                                OutBSO.Periode := 'August';
                            9:
                                OutBSO.Periode := 'September';
                            10:
                                OutBSO.Periode := 'October';
                            11:
                                OutBSO.Periode := 'November';
                            12:
                                OutBSO.Periode := 'December';
                            else
                                Error('-');
                        end;
                    end;
                    // if (SalHead.Status = Enum::"Sales Document Status"::Released) OR (SalHead.Status = Enum::"Sales Document Status"::"Pending Prepayment") then begin
                    // end;
                    if (SalHead.Status <> Enum::"Sales Document Status"::Open) AND (SalHead.Status <> Enum::"Sales Document Status"::Released) AND (SalHead.Status = Enum::"Sales Document Status"::"Pending Prepayment") AND (SalHead.Status = Enum::"Sales Document Status"::"Pending Approval") then begin
                        OutBSO."Close SO Quantity" := SOLine.Quantity;
                        OutBSO."Close SO Value" := SOLine.Quantity * SOLine."Unit Price";
                    end;
                end;
                BSOLine.Reset();
                BSOLine.SetRange("Document Type", Enum::"Sales Document Type"::"Blanket Order");
                BSOLine.SetRange("Document No.", SOLine."Blanket Order No.");
                BSOLine.SetRange("Line No.", SOLine."Blanket Order Line No.");
                if BSOLine.FindFirst() then begin
                    OutBSO."Blanket SO Number" := BSOLine."Document No.";
                    OutBSO."BSO Quantity" := BSOLine.Quantity;
                    OutBSO."BSO Price" := BSOLine."Unit Price";
                    OutBSO."BSO Value" := BSOLine."Amount Including VAT";
                    OutBSO."Outstanding BSO Quantity" := BSOLine.Quantity - BSOLine."Quantity Shipped";
                    OutBSO."Outstanding BSO Amount" := OutBSO."Outstanding BSO Quantity" * OutBSO."BSO Price";
                    OutBSO."Close BSO Quantity" := BSOLine."Quantity Shipped";
                    OutBSO."Close BSO Amount" := BSOLine."Quantity Shipped" * BSOLine."Unit Price";
                end;
                SalInv.Reset();
                SalInv.SetRange("Order No.", SOLine."Document No.");
                SalInv.SetRange("Order Line No.", SOLine."Line No.");
                if SalInv.FindSet() then begin
                    repeat
                        OutBSO."Sales Invoice No" := OutBSO."Sales Invoice No" + SalInv."Document No." + ',';
                        OutBSO."Sales Invoice Quantity" := OutBSO."Sales Invoice Quantity" + SalInv.Quantity;
                        OutBSO.Discount := OutBSO."Sales Invoice Quantity" + SalInv."Line Discount Amount";
                        OutBSO."Nett Sales" := OutBSO."Sales Invoice Quantity" + (SalInv.Quantity * SalInv."Unit Price");
                    until SalInv.Next() = 0;
                end;
                OutBSO."Qty Shipped not Invoiced" := OutBSO."SO Shipped Quantity" - OutBSO."Sales Invoice Quantity";
                OutBSO."Amount Shipped not Invoiced" := SOLine."Unit Price" * OutBSO."Qty Shipped not Invoiced";
                OutBSO.Insert();
            until SOLine.Next() = 0;

        end;
    end;
}