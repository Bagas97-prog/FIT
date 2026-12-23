page 50226 "Blanket Sales Order Lines IT"
{
    Caption = 'Blanket Sales Order Lines IT';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Sales Line";
    SourceTableView = where("Document Type" = const("Blanket Order"));
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field("CATEGORY SALES"; DimensionSegmentation)
                {
                    ApplicationArea = All;
                }
                field("COMPANY GROUP"; ParentCustomerName)
                {
                    ApplicationArea = All;
                }
                field("CUSTOMER"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                }
                field("SHIP TO"; Rec."Shipping Billing Address")
                {
                    ApplicationArea = All;
                }
                field("AREA"; DimensionArea)
                {
                    ApplicationArea = All;
                }
                field("PIC SALESMAN"; DimensionSalesman)
                {
                    ApplicationArea = All;
                }
                field("PO PRICE"; POPrice)
                {
                    ApplicationArea = All;
                }
                field("PO YEAR"; POCustomerYear)
                {
                    ApplicationArea = All;
                }
                field("PO MONTH"; POCustomerMonth)
                {
                    ApplicationArea = All;
                }
                field("PO DATE"; Rec."PO Customer Date")
                {
                    caption = 'PO Customer Date';
                    ApplicationArea = All;
                }
                field("PO DATE RECEIVE"; Rec."PO Date Received")
                {
                    Caption = 'PO Date Received';
                    ApplicationArea = All;
                }
                // field("PO Date Received"; Rec."PO Date Received")
                // {
                //     ApplicationArea = All;
                // }
                field("Deadline Delivery Date Start"; Rec."Deadline Delivery Date Start")
                {
                    ApplicationArea = All;
                }
                field("Deadline Delivery Date End"; Rec."Deadline Delivery Date End")
                {
                    ApplicationArea = All;
                }
                // field("DEADLINE DELIVERY (YEAR)"; DeadlineDeliveryYear)
                // {
                //     ApplicationArea = All;
                // }
                // field("DEADLINE DELIVERY (MONTH)"; DeadlineDeliveryMonth)
                // {
                //     ApplicationArea = All;
                // }
                // field("DEADLINE DELIVERY (DATE)"; DeadlineDeliveryDate)
                // {
                //     ApplicationArea = All;
                // }
                field("TENDER"; Rec."Tender")
                {
                    ApplicationArea = All;
                }
                field("PO NUMBER"; Rec."PO Number")
                {
                    ApplicationArea = All;
                }
                field("BSO NUMBER"; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("SO NUMBER"; SOnumber)
                {
                    ApplicationArea = All;
                }
                field("TERMS"; Rec."Terms")
                {
                    ApplicationArea = All;
                }
                field("WAREHOUSE"; Warehouse)
                {
                    ApplicationArea = All;
                }
                field("PACKAGING CATEGORY"; Rec."PACKAGING CATEGORY")
                {
                    ApplicationArea = All;
                }
                field("TRANSPORTER"; Transporter)
                {
                    ApplicationArea = All;
                }
                field("CATEGORY PRODUCT"; CategoryProduct)
                {
                    ApplicationArea = All;
                }
                field("BRAND"; Brand)
                {
                    ApplicationArea = All;
                }
                field("SKU"; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("PRODUCT"; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("PO Quantity"; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("PRICE PO (Rp)"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field("PO AMOUNT (Rp)"; POAmount)
                {
                    ApplicationArea = All;
                }
                field("TOTAL SALES QUANTITY"; TotalSalesQuantity)
                {
                    ApplicationArea = All;
                }
                field("TOTAL SALES DISCOUNT"; TotalSalesDiscount)
                {
                    ApplicationArea = All;
                }
                field("TOTAL SALES AMOUNT"; TotalSalesAmount)
                {
                    ApplicationArea = All;
                }
                field("REMAINING BSO QUANTITY"; RemainingBSOQuantity)
                {
                    ApplicationArea = All;
                }
                field("REMAINING BSO AMOUNT"; RemainingBSOAmount)
                {
                    ApplicationArea = All;
                }

                field("SHIPMENT NOT YET INVOICED QUANTITY"; ShipmentNotYetInvoicedQuantity)
                {
                    ApplicationArea = All;
                }
                field("SHIPMENT NOT YET INVOICED AMOUNT"; ShipmentNotYetInvoicedAmount)
                {
                    ApplicationArea = All;
                }
                field("IN TRANSIT QUANTITY"; InTransitQuantity)
                {
                    ApplicationArea = All;
                }
                field("IN TRANSIT AMOUNT"; InTransitAmount)
                {
                    ApplicationArea = All;
                }
                field("OUTSTANDING BSO QUANTITY"; OutstandingBSOQuantity)
                {
                    ApplicationArea = All;
                }
                field("OUTSTANDING BSO AMOUNT"; OutstandingBSOAmount)
                {
                    ApplicationArea = All;
                }
                field("REMARKS OUTSTANDING"; RemarksOutstanding)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        GetRequiredData();
    end;

    local procedure ClearRequiredData()
    begin
        ParentCustomerName := '';
        DimensionSegmentation := '';
        DimensionArea := '';
        DimensionSalesman := '';
        POPrice := 0;
        POCustomerYear := '';
        POCustomerMonth := '';
        SONumber := '';
        Warehouse := '';
        Transporter := '';
        CategoryProduct := '';
        Brand := '';
        POAmount := 0;
        TotalSalesQuantity := 0;
        TotalSalesDiscount := 0;
        TotalSalesAmount := 0;
        RemainingBSOQuantity := 0;
        RemainingBSOAmount := 0;
        ShipmentNotYetInvoicedQuantity := 0;
        ShipmentNotYetInvoicedAmount := 0;
        InTransitQuantity := 0;
        InTransitAmount := 0;
        OutstandingBSOQuantity := 0;
        OutstandingBSOAmount := 0;
        RemarksOutstanding := '';
        customer.Reset();
        DimensionSetEntry.Reset();
        BSOHeader.Reset();
        SOLines.Reset();
        Location.Reset();
        DefaultDimension.Reset();
        SILines.Reset();
        DOLines.Reset();
    end;


    local procedure GetRequiredData()
    begin
        ClearRequiredData();
        if Customer.Get(Rec."Sell-to Customer No.") then
            ParentCustomerName := customer.Name;
        if DimensionSetEntry.Get(Rec."Dimension Set ID", 'SEGMENTATION') then
            DimensionSegmentation := DimensionSetEntry."Dimension Value Code";
        if DimensionSetEntry.Get(Rec."Dimension Set ID", 'AREA') then
            DimensionArea := DimensionSetEntry."Dimension Value Code";
        if DimensionSetEntry.Get(Rec."Dimension Set ID", 'SALESMAN') then
            DimensionSalesman := DimensionSetEntry."Dimension Value Code";
        // if BSOHeader.Get(Rec."Document Type", Rec."Document No.") then begin
        //     if BSOHeader."PO Customer Date" <> 0D then begin
        //         POCustomerYear := Format(Date2DMY(BSOHeader."PO Customer Date", 3));
        //         POCustomerMonth := Format(Date2DMY(BSOHeader."PO Customer Date", 2));
        //     end;
        //     POCustomerDate := BSOHeader."PO Customer Date";
        //     PONumber := BSOHeader."No. PO Customer";
        //     Terms := BSOHeader."Payment Terms Code";
        //     PODateReceive := BSOHeader."PO Date Receive";
        //     DeadlineDeliveryYear := BSOHeader."Deadline Delivery Year";
        //     DeadlineDeliveryMonth := BSOHeader."Deadline Delivery Month";
        //     DeadlineDeliveryDate := BSOHeader."Deadline Delivery Date";
        //     TENDER := BSOHeader.TENDER;
        //     ShippingBillingAddress := BSOHeader."Shipping Billing Address";
        // end;
        SOLines.SetRange("Document Type", enum::"Sales Document Type"::Order);
        SOLines.SetRange("Blanket Order No.", Rec."Document No.");
        SOLines.SetRange("Blanket Order Line No.", Rec."Line No.");
        if SOLines.FindSet() then
            repeat
                SOnumber += SOLines."Document No." + ';';
                PTSLines.Reset();
                PTSLines.SetRange("No SO", SOLines."Document No.");
                PTSLines.SetRange("Item No.", SOLines."No.");
                if PTSLines.CalcSums(Quantity) then InTransitQuantity := PTSLines.Quantity;
            until SOLines.Next() = 0;
        if SOnumber <> '' then
            SOnumber := DelStr(SOnumber, StrLen(SOnumber), 1);
        if Location.Get(SOLines."Location Code") then
            Warehouse := Location.Name;
        if DefaultDimension.Get(27, Rec."No.", 'CATEGORY PRODUCT') then
            CategoryProduct := DefaultDimension."Dimension Value Name";
        if DefaultDimension.Get(27, Rec."No.", 'PRODUCT') then
            Brand := DefaultDimension."Dimension Value Name";
        POAmount := Rec.Quantity * Rec."Unit Price";
        SILines.SetRange("Blanket Order No.", Rec."Document No.");
        SILines.SetRange("Blanket Order Line No.", Rec."Line No.");
        // check start
        PSCML.SetRange("Blanket Order No.", Rec."Document No.");
        PSCML.SetRange("Blanket Order Line No.", Rec."Line No.");
        if SIlines.CalcSums("Quantity") then
            TotalSalesQuantity := SILines."Quantity";
        if PSCML.CalcSums(Quantity) then
            TotalSalesQuantity := TotalSalesQuantity - PSCML.Quantity;
        if SILines.CalcSums("Line Discount Amount") then
            TotalSalesDiscount := SILines."Line Discount Amount";
        if PSCML.CalcSums("Line Discount Amount") then
            TotalSalesDiscount := TotalSalesDiscount - PSCML."Line Discount Amount";
        if SILines.CalcSums("Line Amount") then
            TotalSalesAmount := SILines."Line Amount";
        if PSCML.CalcSums("Line Amount") then
            TotalSalesAmount := TotalSalesAmount - PSCML."Line Amount";
        RemainingBSOQuantity := Rec.Quantity - TotalSalesQuantity;
        RemainingBSOAmount := RemainingBSOQuantity * Rec."Unit Price";
        //  check end
        DOLines.SetRange("Blanket Order No.", Rec."Document No.");
        DOLines.SetRange("Blanket Order Line No.", Rec."Line No.");
        if DOLines.CalcSums("Qty. Shipped Not Invoiced") then begin
            ShipmentNotYetInvoicedQuantity := DOLines."Qty. Shipped Not Invoiced";
            ShipmentNotYetInvoicedAmount := ShipmentNotYetInvoicedQuantity * Rec."Unit Price";
        end;
        if (DOLines.CalcSums(Quantity)) AND (InTransitQuantity > 0) then
            if (InTransitQuantity - DOLines.Quantity) >= 0 then InTransitQuantity := InTransitQuantity - DOLines.Quantity;
        if InTransitQuantity < 0 then InTransitQuantity := 0;
        InTransitAmount := InTransitQuantity * Rec."Unit Price";
        if InTransitQuantity > 0 then begin
            OutstandingBSOQuantity := RemainingBSOQuantity - InTransitQuantity;
            OutstandingBSOAmount := OutstandingBSOQuantity * Rec."Unit Price";
        end Else begin
            OutstandingBSOQuantity := RemainingBSOQuantity;
            OutstandingBSOAmount := RemainingBSOAmount;
        end;
    end;

    var
        customer: Record Customer;
        DimensionSetEntry: Record "Dimension Set Entry";
        BSOHeader: Record "Sales Header";
        SOLines: Record "Sales Line";
        Location: Record Location;
        DefaultDimension: Record "Default Dimension";
        SILines: Record "Sales Invoice Line";
        DOLines: Record "Sales Shipment Line";
        PTSLines: Record "Transfer Shipment Line";
        PSCML: Record "Sales Cr.Memo Line";
        // -----------------------------------------------
        ParentCustomerName: Text[300];
        DimensionSegmentation: text[100];
        DimensionArea: text[100];
        DimensionSalesman: text[100];
        POPrice: Decimal;
        POCustomerYear: Text[20];
        POCustomerMonth: Text[20];
        SONumber: Text;
        Warehouse: Text[100];
        Transporter: Text;
        CategoryProduct: Text[100];
        Brand: Text[100];
        POAmount: Decimal;
        TotalSalesQuantity: Decimal;
        TotalSalesDiscount: Decimal;
        TotalSalesAmount: Decimal;
        RemainingBSOQuantity: Decimal;
        RemainingBSOAmount: Decimal;
        ShipmentNotYetInvoicedQuantity: Decimal;
        ShipmentNotYetInvoicedAmount: Decimal;
        InTransitQuantity: Decimal;
        InTransitAmount: Decimal;
        OutstandingBSOQuantity: Decimal;
        OutstandingBSOAmount: Decimal;
        RemarksOutstanding: Text;
}