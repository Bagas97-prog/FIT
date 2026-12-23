reportextension 50206 "SPP Report Ext" extends "SPP Report"
{
    dataset
    {
        add(Sales_Line)
        {
            column(Description_2; "Description 2") { }
        }
    }
}