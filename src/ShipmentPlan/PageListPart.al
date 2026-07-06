page 50212 "Shipment Plan Lines"
{
    Caption = 'Shipment Plan Lines';
    PageType = ListPart;
    ApplicationArea = All;
    SourceTable = "Shipment Plan Head Line";
    AutoSplitKey = true;
    MultipleNewLines = true;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Plan No."; Rec."Plan No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Line No"; Rec."Line No")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("SO No"; Rec."SO No")
                {
                    Editable = false;
                    Caption = 'No BSO';
                    ApplicationArea = All;
                }
                field("PO NO"; Rec."PO NO")
                {
                    ApplicationArea = All;
                }
                field(Customer; Rec.Customer)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Ship to"; Rec."Ship to")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(TERMS; Rec.TERMS)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(SKU; Rec.SKU)
                {
                    ApplicationArea = All;
                }
                field("Area"; Rec."Area")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Brand; Rec.Brand)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Product; Rec.Product)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Price PO (Rp)"; Rec."Price PO (Rp)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Order Amount"; Rec."Order Amount")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Sales Amount"; Rec."Sales Amount")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                // ------------------------
                field("Shipped D1"; Rec."Shipped D1")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Plan D1"; Rec."Plan D1")
                {
                    ApplicationArea = All;
                }
                field("Shipped D2"; Rec."Shipped D2")
                {

                    Editable = false;
                    ApplicationArea = All;
                }
                field("Plan D2"; Rec."Plan D2")
                {
                    ApplicationArea = All;
                }
                field("Shipped D3"; Rec."Shipped D3")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Plan D3"; Rec."Plan D3")
                {
                    ApplicationArea = All;
                }
                field("Shipped D4"; Rec."Shipped D4")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Plan D4"; Rec."Plan D4")
                {
                    ApplicationArea = All;
                }
                field("Shipped D5"; Rec."Shipped D5")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Plan D5"; Rec."Plan D5")
                {
                    ApplicationArea = All;
                }
                field("Shipped D6"; Rec."Shipped D6")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Plan D6"; Rec."Plan D6")
                {
                    ApplicationArea = All;
                }
                field("Shipped D7"; Rec."Shipped D7")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Plan D7"; Rec."Plan D7")
                {
                    ApplicationArea = All;
                }
                field("Shipped D8"; Rec."Shipped D8")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Plan D8"; Rec."Plan D8")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}