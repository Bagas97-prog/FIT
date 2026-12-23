reportextension 50200 MyExtension extends "Cetakan - Sales Invoice"
{
    dataset
    {
        add("Sales Invoice Header")
        {
            column(Surat_jalan_FIT; "Surat jalan FIT") { }
        }
        add("Sales Invoice Line")
        {
            column(Line_Discount_Amount; "Line Discount Amount") { }
            column(Discount_Program; "Discount Program") { }
            column(AmountIT; Amount) { }
            column(Amount_Including_VAT; "Amount Including VAT") { }
            column(VAT__; "VAT %") { }
        }
    }
}