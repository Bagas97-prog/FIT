//RJ FIT GAP S.32 
report 50207 "Cetakan - Sales Invoice IT"
{
    Caption = 'Cetakan - Sales Invoice';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './Rdlc/Rep.50207.SalesInvoice.rdl';
    // Invoice buat contoh testing PSI2611000561
    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            RequestFilterFields = "No.";
            // 
            column(Surat_jalan_FIT; "Surat jalan FIT") { }
            column(ConcatePOLine; ConcatePOLine) { }
            // 
            column(CompanyInfo_name; CompanyName) { }
            column(caddress; company.Address)
            {

            }
            column(caddress2; company."Address 2")
            {

            }
            column(ccity; company.City)
            {

            }
            column(cregion; company."Country/Region Code")
            {

            }
            column(cpost; company."Post Code")
            {

            }
            column(cphone; company."Phone No.")
            {

            }
            column(CompanyInfo_logo; CompanyInfo.Picture) { }
            column(No_; "No.")
            {

            }
            column(Posting_Date; "Document Date")
            {

            }
            column(Payment_Terms_Code; Payment_Terms_Code)
            {

            }
            column(Sell_to_Customer_No_; "Sell-to Customer No.")
            {

            }
            column(PO_Customer_No_; PO_Customer_No_)
            {

            }
            //column(orderno; "Order No.")
            column(orderno; orderno)
            {

            }
            column(Currency_Code; "Currency Code")
            {

            }
            column(No__Faktur_Pajak; "No. Faktur Pajak")
            {

            }
            column(custname; custname)
            {

            }
            column(custtelp; custtelp)
            {

            }
            column(custfax; custfax)
            {

            }
            column(custvatreg; custvatreg)
            {

            }
            column(custaddress; "Sales Invoice Header"."Pajak Address")
            {

            }
            column(custaddress2; custaddress2)
            {

            }
            column(custcity; custcity)
            {

            }
            column(custcontact; custcontact)
            {

            }
            column(contactphone; contactphone)
            {

            }
            column(banktransfer; banktransfer)
            {

            }
            column(bankrecno; bankrecno)
            {

            }
            column(Due_Date; "Due Date")
            {

            }
            column(shipno; shipno)
            {

            }
            column(lastapproved; lastapproved)
            {

            }
            column(remark; remark)
            {

            }
            column(tax; tax)
            { }

            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                DataItemLink = "Document No." = FIELD("No.");
                DataItemTableView = where("Prepayment Line" = filter(false), "No." = filter(<> ''));
                // 
                column(Line_Discount_Amount; "Line Discount Amount") { }
                column(Discount_Program; "Discount Program") { }
                column(AmountIT; Amount) { }
                column(Amount_Including_VAT; "Amount Including VAT") { }
                column(VAT__; "VAT %") { }
                column(POLine; POLine) { }
                // 
                column(itemno; "No.")
                {

                }
                column(Description; _Desc)
                {

                }
                column(LineDescription; Description) { }
                column(LineDescription_2; "Description 2") { }
                column(ItemDesc2; _Item."Description 2") { }
                column(Quantity; Quantity)
                {

                }
                column(Unit_Price; "Unit Price")
                {

                }
                column(nourut; nourut)
                {

                }
                column(Line_Amount; "Line Amount")
                {

                }
                column(Disc__Lv__1____; "Disc. Lv. 1 (%)")
                {

                }
                column(Disc__Lv__2____; "Disc. Lv. 2 (%)")
                {

                }
                column(amount; amount)
                {

                }
                column(amt; amt)
                {

                }
                column(amtdisclv1; amtdisclv1)
                {

                }
                column(amtdisclv2; amtdisclv2)
                {

                }
                column(totaldisc; totaldisc)
                {

                }
                column(dpp; dpp)
                {

                }
                column(ppn; ppn)
                {

                }
                column(totamt; totamt)
                {

                }
                column(said; said) { }
                column(border; border)
                {

                }

                trigger OnPreDataItem()
                var
                    myInt: Integer;
                begin
                    nourut := 0;
                end;

                trigger OnAfterGetRecord()
                begin
                    //<<
                    if _Item.Get("No.") then begin
                        _Desc := _Item."Description 2";
                    end else begin
                        _Desc := Description;
                    end;
                    //>>
                    amt := 0;
                    amtdisclv1 := 0;
                    amtdisclv2 := 0;
                    totaldisc := 0;


                    if "No." <> '' then
                        nourut := nourut + 1;

                    border := nourut;
                    if border MOD 9 = 0 then
                        border := 0;

                    amt := (Quantity * "Unit Price");
                    amtdisclv1 := amt * ("Disc. Lv. 1 (%)" / 100);

                    if "Disc. Lv. 1 (%)" <> 0 then
                        amtdisclv2 := (amt - amtdisclv1) * ("Disc. Lv. 2 (%)" / 100)//fix code in 110523
                    else
                        amtdisclv2 := amt * ("Disc. Lv. 2 (%)" / 100);

                    totaldisc := amt - amtdisclv1 - amtdisclv2;

                    ppn := totaldisc * ("VAT %" / 100);
                    totamt := totaldisc + ppn;
                    said := cu_said.Terbilang(totamt, '', true);//grandtotal, '');
                    POLine := GetPOBST("Sales Invoice Line"."Shipment No.", "Shipment Line No.");
                end;

            }
            trigger OnAfterGetRecord()
            begin
                if grec_cust.get("Sell-to Customer No.") then begin
                    custname := grec_cust."Pajak Name";
                    custtelp := grec_cust."Phone No.";
                    custfax := grec_cust."Fax No.";
                    custvatreg := grec_cust."VAT Registration No.";
                    custaddress := grec_cust."Pajak Address";
                    custcity := grec_cust.City;
                    if grec_contact.get(grec_cust."Primary Contact No.") then begin
                        custcontact := grec_contact.Name;
                        contactphone := grec_contact."Phone No.";
                    end;
                end;

                if grec_bank.get(bankname) then begin
                    banktransfer := grec_bank.Name;
                    bankrecno := grec_bank."Bank Account No.";
                end;

                shipno := '';
                grec_sil.Reset();
                grec_sil.SetRange("Document No.", "No.");
                grec_sil.SetFilter("Shipment No.", '<>%1', '');
                if grec_sil.FindFirst() then begin
                    repeat

                        if shipmentno <> grec_sil."Shipment No." then begin
                            shipmentno := grec_sil."Shipment No.";
                            shipno := shipno + '   ' + grec_sil."Shipment No." + '   ';
                        end;
                        if shipmentno = grec_sil."Shipment No." then
                            shipno := shipno + '   ';

                        tax := grec_sil."VAT %";

                        grec_ssh.reset;
                        grec_ssh.SetRange("No.", shipmentno);
                        if grec_ssh.FindFirst() then
                            orderno := grec_ssh."Order No.";

                        grec_sh.reset;
                        grec_sh.SetRange("No.", orderno);
                        if grec_sh.FindFirst() then
                            PO_Customer_No_ := grec_sh."No. PO Customer";
                    until grec_sil.next = 0;
                end
                else begin

                    orderno := "Order No.";

                    grec_sh.reset;
                    grec_sh.SetRange("No.", "Order No.");
                    if grec_sh.FindFirst() then
                        PO_Customer_No_ := grec_sh."No. PO Customer";
                end;

                grec_sil.Reset();
                grec_sil.SetRange("Document No.", "Sales Invoice Header"."No.");
                grec_sil.SetFilter("VAT Prod. Posting Group", '<>%1', '');
                if grec_sil.FindFirst() then;
                if tax = 0 then
                    tax := grec_sil."VAT %";


                rec_payterms.reset;
                rec_payterms.SetRange(Code, "Payment Terms Code");
                if rec_payterms.FindFirst() then
                    Payment_Terms_Code := rec_payterms.Description;

                rec_appentry.reset;
                rec_appentry.SetFilter("Table ID", '112');
                rec_appentry.SetRange("Document No.", "No.");
                if rec_appentry.FindLast() then
                    lastapproved := rec_appentry."Approver ID";


                DocRemark.Reset();
                DocRemark.SetRange("Remark Type", DocRemark."Remark Type"::Tail);
                DocRemark.SetRange("Table No.", 112);
                DocRemark.SetRange("Document No.", "No.");
                if DocRemark.FindSet() then begin
                    repeat
                        if remark = '' then
                            remark := DocRemark.Remark
                        else
                            remark := remark + ';' + DocRemark.Remark
                    until DocRemark.Next() = 0;
                end;
                ConcatePOLine := GetAllPOBST("Sales Invoice Header"."No.");
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(bankname; bankname)
                    {
                        ApplicationArea = All;
                        Caption = 'Bank Transfer';
                        TableRelation = "Bank Account"."No." where("Bank Account No." = filter(<> ''));
                    }
                }
            }
        }

        actions
        {
            area(processing)
            {
            }
        }
    }
    trigger OnInitReport()
    var
        myInt: Integer;
    begin
        company.get;
        CompanyInfo.Get;
        CompanyInfo.CalcFields(Picture);
    end;

    var

        cu_said: Codeunit "Terbilang v.2";
        said: Text;
        border: Decimal;
        rec_appentry: Record "Approval Entry";
        lastapproved: Text;
        tax: Decimal;
        grec_sil: Record "Sales Invoice Line";
        grec_ssl: Record "Sales Shipment Line";
        grec_ssh: Record "Sales Shipment Header";
        grec_sh: Record "Sales Header";
        company: Record "Company Information";
        grec_cust: Record Customer;
        custname: Text[250];
        custtelp: Text[50];
        custfax: Text[50];
        custvatreg: Text[50];
        custaddress: Text[250];
        custaddress2: Text[250];
        custcity: Text[50];
        PO_Customer_No_: Text[50];
        CompanyInfo: Record "Company Information";

        custcontact: Text[50];
        grec_contact: Record Contact;
        contactphone: Text[50];
        grec_bank: Record "Bank Account";
        bankname: Text[50];
        banktransfer: Text[50];
        bankrecno: Text[50];
        nourut: Integer;
        grec_pt: Record "Payment Terms";
        amt: Decimal;
        amtdisclv1: Decimal;
        amtdisclv2: Decimal;
        totaldisc: Decimal;
        dpp: Decimal;
        ppn: Decimal;
        totamt: Decimal;
        orderno: Code[20];
        shipno: Code[1500];
        shipmentno: Code[50];
        Payment_Terms_Code: Text;
        rec_payterms: Record "Payment Terms";
        docremark: Record "Document Remark";
        remark, _Desc : Text;
        _Item: Record Item;
        // 
        POLine: text[250];
        ConcatePOLine: Text[999999999];

    procedure GetPOBST(ShipmentNo: Code[20]; ShipmentLineNo: Integer): Text
    var
        PSSL: Record "Sales Shipment Line";
    begin
        if PSSL.Get(ShipmentNo, ShipmentLineNo) then exit(PSSL."PO No. BST");
        exit('');
    end;

    procedure GetAllPOBST(InvoiceNo: Code[20]): Text
    var
        SalesInvLine: Record "Sales Invoice Line";
        SalesShptLine: Record "Sales Shipment Line";
        POList: List of [Text];
        PO: Text;
        Result: Text;
    begin
        SalesInvLine.SetRange("Document No.", InvoiceNo);
        SalesInvLine.SetFilter("Shipment No.", '<>%1', '');
        if SalesInvLine.FindSet() then
            repeat
                if SalesShptLine.Get(SalesInvLine."Shipment No.", SalesInvLine."Shipment Line No.") then
                    if SalesShptLine."PO No. BST" <> '' then
                        if not POList.Contains(SalesShptLine."PO No. BST") then
                            POList.Add(SalesShptLine."PO No. BST");
            until SalesInvLine.Next() = 0;

        foreach PO in POList do begin
            if Result <> '' then
                Result += ';';
            Result += PO;
        end;

        exit(Result);
    end;
}