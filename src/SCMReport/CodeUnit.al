codeunit 50202 "SCM Report"
{
    trigger OnRun()
    begin
        CopySCMLine();
    end;

    procedure CopySCMLine()
    var
        SCMNum: Code[20];
    begin
        SCMNum := '';
        SCMReport.DeleteAll();
        if SCMLine.FindSet then
            repeat
                if (SCMNum = '') OR (SCMNum <> SCMLine."Document No.") then begin
                    SourDoc := SCMLine.Description;
                    SCMNum := SCMLine."Document No.";
                    StringLength := StrLen(SCMLine.Description);
                end;
                if SCMLine.Type = Enum::"Sales Line Type"::" " then begin
                    if StringLength < StrLen(SCMLine.Description) then begin
                        SourDoc := SCMLine.Description;
                        StringLength := StrLen(SCMLine.Description);
                    end;
                end
                else begin
                    SCMReport.Init();
                    if (SCMLine.Type <> Enum::"Sales Line Type"::" ") and (SCMLine."Line No." = 10000) then begin
                        SourDoc := '';
                        StringLength := 0;
                    end;
                    NoPK := NoPK + 1;
                    SCMReport."No." := NoPK;
                    SCMReport."Item Description" := SCMLine.Description;
                    SCMReport."Item No." := SCMLine."No.";
                    SCMReport."No. SCM" := SCMLine."Document No.";
                    SCMReport."Posting Date" := SCMLine."Posting Date";
                    SCMReport.Quantity := SCMLine.Quantity;
                    // SCMReport."Unit Cost" := SCMLine."Unit Cost";
                    // SCMReport."COGS Amount" := SCMLine."Unit Cost" * SCMLine.Quantity;
                    SCMReport."Unit Price" := SCMLine."Unit Price";
                    SCMReport."Line Discount %" := (SCMLine."Unit Price" / 100) * SCMLine."Line Discount %";
                    SCMReport."Line Discount Amount" := SCMReport."Line Discount %" * SCMReport.Quantity;
                    SCMReport."Nett Price" := SCMReport."Unit Price" - SCMReport."Discount %";
                    SCMReport."VAT %" := SCMLine."VAT %";
                    SCMReport."Amount" := SCMLine."Amount";
                    SCMReport."Nett Sales" := SCMReport.Amount - SCMReport."Line Discount Amount";
                    SCMReport."Amount Including Vat" := SCMLine."Amount Including Vat";
                    SCMReport."Vat Amount" := (SCMLine."Vat Base Amount" / 100) * SCMLine."VAT %";
                    SCMReport."Gen. Bus. Posting Group" := SCMLine."Gen. Bus. Posting Group";
                    ValueEntry.SetRange("Document No.", SCMLine."Document No.");
                    ValueEntry.SetRange("Document Line No.", SCMLine."Line No.");
                    if ValueEntry.FindSet() then begin
                        repeat
                            SCMReport."Unit Cost" := SCMReport."Unit Cost" + ValueEntry."Cost per Unit";
                            SCMReport."COGS Amount" := SCMReport."COGS Amount" + ValueEntry."Cost Amount (Actual)";
                        until ValueEntry.Next = 0;
                    end
                    else begin
                        SCMReport."Unit Cost" := 0;
                        SCMReport."COGS Amount" := 0;
                    end;
                    ValueEntry.Reset();
                    SCMHead.SetRange("No.", SCMLine."Document No.");
                    SCMHead.FindFirst();
                    SCMReport."External Doc. No." := SCMHead."External Document No.";
                    SCMReport."Terms Of Payment" := SCMHead."Payment Terms Code";
                    SCMHead.Reset();
                    SCMReport.Type := SCMLine.Type;
                    SCMReport."Source Document 2" := SourDoc;
                    Customer.SetRange("No.", SCMLine."Sell-to Customer No.");
                    Customer.FindFirst();
                    SCMReport."Customer Name" := Customer.Name;
                    SCMReport."Customer No" := Customer."No.";
                    SCMReport."NPWP" := Customer."VAT Registration No.";
                    SCMReport."Address" := Customer.Address;
                    if CopyStr(Customer."No.", 1, 3) = 'CEX' then SCMReport."Distributor Type" := 'External';
                    if CopyStr(Customer."No.", 1, 3) = 'CIN' then SCMReport."Distributor Type" := 'Internal';
                    if CopyStr(Customer."No.", 1, 3) = 'CHO' then SCMReport."Distributor Type" := 'Head Office';
                    Customer.Reset();
                    BSOL.SetRange("Document No.", SCMLine."Blanket Order No.");
                    BSOL.SetRange("Line No.", SCMLine."Blanket Order Line No.");
                    if BSOL.FindFirst then begin
                        // INI SEGMENTATION --------------------------------------------------------------------------------------------------------------------------------------
                        DimensionEntry.SetRange("Dimension Set ID", BSOL."Dimension Set ID");
                        DimensionEntry.SetRange("Dimension Code", 'SEGMENTATION');
                        if DimensionEntry.findfirst() then begin
                            DimensionValue.SetRange("Dimension Code", DimensionEntry."Dimension Code");
                            DimensionValue.SetRange(Code, DimensionEntry."Dimension Value Code");
                            if DimensionValue.findfirst() then begin
                                SCMReport."Sales Channel" := DimensionValue.Name;
                            end;
                            DimensionValue.Reset();
                        end;
                        DimensionEntry.Reset();
                        // INI SEGMENTATION --------------------------------------------------------------------------------------------------------------------------------------
                        // INI AREA --------------------------------------------------------------------------------------------------------------------------------------
                        DimensionEntry.SetRange("Dimension Set ID", BSOL."Dimension Set ID");
                        DimensionEntry.SetRange("Dimension Code", 'AREA');
                        if DimensionEntry.findfirst() then begin
                            DimensionValue.SetRange("Dimension Code", DimensionEntry."Dimension Code");
                            DimensionValue.SetRange(Code, DimensionEntry."Dimension Value Code");
                            if DimensionValue.findfirst() then begin
                                SCMReport."AREA Name" := DimensionValue.Name;
                            end;
                            DimensionValue.Reset();
                        end;
                        DimensionEntry.Reset();
                        // INI AREA --------------------------------------------------------------------------------------------------------------------------------------
                        // INI SALES --------------------------------------------------------------------------------------------------------------------------------------
                        DimensionEntry.SetRange("Dimension Set ID", BSOL."Dimension Set ID");
                        DimensionEntry.SetRange("Dimension Code", 'SALESMAN');
                        if DimensionEntry.findfirst() then begin
                            DimensionValue.SetRange("Dimension Code", DimensionEntry."Dimension Code");
                            DimensionValue.SetRange(Code, DimensionEntry."Dimension Value Code");
                            if DimensionValue.findfirst() then begin
                                SCMReport.Sales := DimensionValue.Name;
                            end;
                            DimensionValue.Reset();
                        end;
                        DimensionEntry.Reset();
                        // INI SALES --------------------------------------------------------------------------------------------------------------------------------------
                    end;
                    BSOL.Reset();
                    SCMReport."Line No." := SCMLine."Line No.";
                    /*
                    CekTanggal := Date2DMY(SCMLine."Posting Date", 2);
                    if CekTanggal = 1 then
                        SCMReport.Periode := 'JAN';
                    if CekTanggal = 2 then
                        SCMReport.Periode := 'FEB';
                    if CekTanggal = 3 then
                        SCMReport.Periode := 'MAR';
                    if CekTanggal = 4 then
                        SCMReport.Periode := 'APR';
                    if CekTanggal = 5 then
                        SCMReport.Periode := 'MEI';
                    if CekTanggal = 6 then
                        SCMReport.Periode := 'JUN';
                    if CekTanggal = 7 then
                        SCMReport.Periode := 'JUL';
                    if CekTanggal = 8 then
                        SCMReport.Periode := 'AGU';
                    if CekTanggal = 9 then
                        SCMReport.Periode := 'SEP';
                    if CekTanggal = 10 then
                        SCMReport.Periode := 'OKT';
                    if CekTanggal = 11 then
                        SCMReport.Periode := 'NOV';
                    if CekTanggal = 12 then
                        SCMReport.Periode := 'DES';
                        */
                    SCMReport.Insert();
                end;
            until SCMLine.Next = 0;
        SCMLine.Reset();
    end;

    var
        SCMLine: Record "Sales Cr.Memo Line";
        SCMHead: Record "Sales Cr.Memo Header";
        SCMReport: Record "Sales Credit Memo Report";
        NoPK: Integer;
        Customer: Record Customer;
        SourDoc: Text[100];
        CekTanggal: Integer;
        BSOL: Record "Sales Line";
        DimensionEntry: Record "Dimension Set Entry";
        DimensionValue: Record "Dimension Value";
        ValueEntry: Record "Value Entry";
        StringLength: Integer;
}