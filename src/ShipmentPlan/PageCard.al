page 50211 "Shipment Plan Card"
{
    Caption = 'Shipment Plan Card';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Shipment Plan Head";


    layout
    {
        area(Content)
        {
            group("Shipment Plan")
            {
                field("Plan No."; Rec."Plan No.")
                {
                    ApplicationArea = All;
                }
                field(Week; Rec.Week)
                {
                    ToolTip = 'Week 1 Tanggal 1 - 8, Week 2 Tanggal 9 - 16, Week 3 Tanggal 17 - 24, Week 4 Tanggal 25 - 31';
                    ApplicationArea = All;
                }

                field(Month; Rec.Month)
                {
                    ApplicationArea = All;
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        Rec."Plan No." := 'PLAN ' + Format(rec.Week) + ' ' + Format(rec.Month) + '' + Format(rec.Year);
                    end;
                }
            }
            part("Shipment Plan Lines"; "Shipment Plan Lines")
            {
                SubPageLink = "Plan No." = field("Plan No.");
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Update)
            {
                Caption = 'Update Data';
                ApplicationArea = All;
                Image = UpdateXML;
                trigger OnAction()
                begin
                    GenerateShipedQuantity();
                end;
            }
        }
    }
    local procedure GenerateShipedQuantity();
    var
        SPL: Record "Shipment Plan Head Line";
        TSL: Record "Transfer Shipment Line";
        // mes: Text[2147483647];
        month: Integer;
        startD: Integer;
        daysInMonth: Integer;
        lastDayOfMonth: date;
    begin
        if rec.Month = rec.Month::January then month := 01;
        if rec.Month = rec.Month::February then month := 02;
        if rec.Month = rec.Month::March then month := 03;
        if rec.Month = rec.Month::April then month := 04;
        if rec.Month = rec.Month::May then month := 05;
        if rec.Month = rec.Month::June then month := 06;
        if rec.Month = rec.Month::July then month := 07;
        if rec.Month = rec.Month::August then month := 08;
        if rec.Month = rec.Month::September then month := 09;
        if rec.Month = rec.Month::October then month := 10;
        if rec.Month = rec.Month::November then month := 11;
        if rec.Month = rec.Month::December then month := 12;
        if rec.Week = rec.Week::"Week 1" then startD := 1;
        if rec.Week = rec.Week::"Week 2" then startD := 9;
        if rec.Week = rec.Week::"Week 3" then startD := 17;
        if rec.Week = rec.Week::"Week 4" then startD := 25;
        lastDayOfMonth := CALCDATE('<+1M-<1D>', DMY2Date(1, month, rec.year));
        daysInMonth := DATE2DMY(lastDayOfMonth, 1);
        SPL.Reset();
        SPL.SetRange("Plan No.", Rec."Plan No.");
        if SPL.FindSet() then begin
            repeat
                TSL.Reset();
                TSL.SetRange("No PO", SPL."PO NO");
                TSL.SetRange("Item No.", SPL.SKU);
                if TSL.FindSet() then begin
                    SPL."Sales Quantity" := 0;
                    repeat
                        if TSL."Shipment Date" = DMY2Date(startD, month, rec.year) then SPL."Shipped D1" := SPL."Shipped D1" + TSL.Quantity;
                        if TSL."Shipment Date" = DMY2Date(startD + 1, month, rec.year) then SPL."Shipped D2" := SPL."Shipped D2" + TSL.Quantity;
                        if TSL."Shipment Date" = DMY2Date(startD + 2, month, rec.year) then SPL."Shipped D3" := SPL."Shipped D3" + TSL.Quantity;
                        if TSL."Shipment Date" = DMY2Date(startD + 3, month, rec.year) then SPL."Shipped D4" := SPL."Shipped D4" + TSL.Quantity;
                        if ((startD + 4) <= daysInMonth) then if (TSL."Shipment Date" = DMY2Date(startD + 4, month, rec.year)) then SPL."Shipped D5" := SPL."Shipped D5" + TSL.Quantity;
                        if ((startD + 5) <= daysInMonth) then if (TSL."Shipment Date" = DMY2Date(startD + 5, month, rec.year)) then SPL."Shipped D6" := SPL."Shipped D6" + TSL.Quantity;
                        if ((startD + 6) <= daysInMonth) then if (TSL."Shipment Date" = DMY2Date(startD + 6, month, rec.year)) then SPL."Shipped D7" := SPL."Shipped D7" + TSL.Quantity;
                        if ((startD + 7) <= daysInMonth) then if (TSL."Shipment Date" = DMY2Date(startD + 7, month, rec.year)) then SPL."Shipped D8" := SPL."Shipped D8" + TSL.Quantity;
                        SPL."Sales Quantity" := SPL."Sales Quantity" + TSL.Quantity;
                    until TSL.Next() = 0;
                    SPL."Sales Amount" := SPL."Sales Quantity" * SPL."Price PO (Rp)";
                    SPL."Outstanding Quantity" := SPL."Order Quantity" - SPL."Sales Quantity";
                    SPL."Outstanding Amount" := SPL."Outstanding Quantity" * SPL."Price PO (Rp)";
                    SPL.Modify(true);
                end;
            until SPL.Next() = 0;
        end;
    end;
}