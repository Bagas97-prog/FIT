reportextension 50205 "Sales Order Report Ext" extends "Sales Order Report"
{
    dataset
    {
        add(Sales_Line)
        {
            column(Description_2; "Description 2") { }
        }
    }
}