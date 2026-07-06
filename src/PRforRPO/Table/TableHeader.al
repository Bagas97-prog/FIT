// table 50211 "Bulk Purchase Request Header"
// {
//     DataClassification = ToBeClassified;

//     fields
//     {
//         field(1; "No."; Code[20])
//         {
//             DataClassification = CustomerContent;

//             trigger OnValidate()
//             var
//                 ZYBook: Record "Bulk Purchase Request Header";
//             begin
//                 if "No." < xRec."No." then
//                     if not ZYBook.Get(Rec."No.") then begin
//                         PurchaseSetup.Get();
//                         NoSeries.TestManual(PurchaseSetup."Bulk PR");
//                         "No. Series" := '';
//                     end;
//             end;
//         }
//         field(2; "No. Series"; Code[20])
//         {
//             DataClassification = SystemMetadata;
//             TableRelation = "No. Series";
//         }
//         field(3; "Description"; Text[250])
//         {
//             DataClassification = CustomerContent;
//         }
//         field(4; "Requisition Date"; Date)
//         {
//             DataClassification = CustomerContent;
//         }
//         field(5; "Document Date"; Date)
//         {
//             DataClassification = CustomerContent;
//         }
//         field(6; "Requester"; Code[100])
//         {
//             TableRelation = Employee;
//             DataClassification = CustomerContent;
//         }
//         field(7; "Status"; Option)
//         {
//             DataClassification = CustomerContent;
//             OptionMembers = "Open","Pending Approval","Release";
//         }
//         field(8; "Location Code"; Code[10])
//         {
//             TableRelation = Location;
//             DataClassification = CustomerContent;
//         }
//         field(9; "Global Dimension 1 Code"; Code[20])
//         {
//             TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(1), Blocked = filter(false));
//             DataClassification = CustomerContent;

//             trigger OnValidate()
//             begin
//                 GetDimensionID();
//             end;
//         }
//         field(10; "Global Dimension 2 Code"; Code[20])
//         {
//             TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(2), Blocked = filter(false));
//             DataClassification = CustomerContent;
//             trigger OnValidate()
//             begin
//                 GetDimensionID();
//             end;
//         }
//         field(11; "Dimension Set ID"; Integer)
//         {
//             TableRelation = "Dimension Set Entry";
//             DataClassification = SystemMetadata;
//             Editable = false;
//         }
//         field(12; "Expected Receipt Date"; Date)
//         {
//             DataClassification = CustomerContent;
//         }
//         field(13; "Your Reference"; Text[35])
//         {
//             DataClassification = CustomerContent;
//         }
//         field(14; "Vendor No."; Code[20])
//         {
//             TableRelation = Vendor;
//             DataClassification = CustomerContent;
//             trigger OnValidate()
//             var
//                 Vendor: Record Vendor;
//             begin
//                 Vendor.Reset();
//                 Vendor.SetRange("No.", "Vendor No.");
//                 if Vendor.FindFirst() then
//                     "Vendor Name" := Vendor.Name
//                 else
//                     "Vendor Name" := '';
//             end;
//         }
//         field(15; "Document Date Filter"; Text[100])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(16; "Picture"; MediaSet)
//         {
//             DataClassification = CustomerContent;
//         }
//         field(17; "Due Date"; Date)
//         {
//             DataClassification = CustomerContent;
//         }
//         field(18; "Currency Code"; Code[10])
//         {
//             TableRelation = Currency;
//             DataClassification = CustomerContent;
//         }
//         field(21; "Shortcut Dimension 8 Code"; Code[20])
//         {
//             TableRelation = "Dimension Value".Code where(Blocked = const(false), "Global Dimension No." = const(8));
//             DataClassification = CustomerContent;
//             trigger OnValidate()
//             begin
//                 GetDimensionID();
//             end;
//         }
//         field(22; "Shortcut Dimension 3 Code"; Code[20])
//         {
//             TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(3), Blocked = filter(false));
//             DataClassification = CustomerContent;
//             trigger OnValidate()
//             begin
//                 GetDimensionID();
//             end;
//         }
//         field(23; "Shortcut Dimension 4 Code"; Code[20])
//         {
//             TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(4), Blocked = filter(false));
//             DataClassification = CustomerContent;
//             trigger OnValidate()
//             begin
//                 GetDimensionID();
//             end;
//         }
//         field(24; "Shortcut Dimension 5 Code"; Code[20])
//         {
//             TableRelation = "Dimension Value";
//             DataClassification = CustomerContent;
//             trigger OnValidate()
//             begin
//                 GetDimensionID();
//             end;
//         }
//         // field(25; "Shortcut Dimension 6 Code"; Code[20])
//         // {
//         //     TableRelation = "Dimension Value";
//         //     DataClassification = CustomerContent;
//         //     trigger OnValidate()
//         //     begin
//         //         GetDimensionID();
//         //     end;
//         // }
//         // field(26; "Shortcut Dimension 7 Code"; Code[20])
//         // {
//         //     TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(8), Blocked = filter(false));
//         //     DataClassification = CustomerContent;
//         //     trigger OnValidate()
//         //     begin
//         //         GetDimensionID();
//         //     end;
//         // }
//         field(28; "Requester Name"; Text[150])
//         {
//             DataClassification = CustomerContent;
//         }
//         field(50001; "Purchase Purpose"; Text[100])
//         {
//             DataClassification = CustomerContent;
//         }
//         field(50002; "Expected Arrival"; Date)
//         {
//             DataClassification = CustomerContent;
//         }
//         field(50021; "MonthFolder"; Text[50])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(50022; "DayFolder"; Text[10])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(19; "Line Amount"; Decimal)
//         {
//             DataClassification = CustomerContent;
//         }
//         field(20; "Vendor Name"; Text[250])
//         {
//             DataClassification = CustomerContent;
//         }
//     }

//     keys
//     {
//         key(PK; "No.")
//         {
//             Clustered = true;
//         }
//     }
//     trigger OnInsert()
//     var
//     begin
//         if "No." = '' then begin
//             PurchaseSetup.Get();
//             PurchaseSetup.TestField("Bulk PR");
//             "No. Series" := PurchaseSetup."Bulk PR";
//             if NoSeries.AreRelated(PurchaseSetup."Bulk PR", xRec."No. Series") then
//                 "No. Series" := xRec."No. Series";
//             "No." := NoSeries.GetNextNo("No. Series");
//         end;
//     end;

//     var
//         PurchaseSetup: Record "Purchases & Payables Setup";
//         NoSeries: Codeunit "No. Series";

//     procedure GetDimensionID()
//     var
//         DimSetID: Integer;
//         DimMngmnt: Codeunit DimensionManagement;
//         TemptDimSetEnt: Record "Dimension Set Entry" temporary;
//         DimValue: Record "Dimension Value";
//     begin
//         TemptDimSetEnt.DeleteAll();
//         if "Global Dimension 1 Code" <> '' then begin
//             TemptDimSetEnt.Init();
//             TemptDimSetEnt.Validate("Dimension Code", 'SEGMENTATION');
//             TemptDimSetEnt.Validate("Dimension Value Code", "Global Dimension 1 Code");
//             TemptDimSetEnt.Insert();
//         end;
//         if "Global Dimension 2 Code" <> '' then begin
//             TemptDimSetEnt.Init();
//             TemptDimSetEnt.Validate("Dimension Code", 'DEPT');
//             TemptDimSetEnt.Validate("Dimension Value Code", "Global Dimension 2 Code");
//             TemptDimSetEnt.Insert();
//         end;
//         if "Shortcut Dimension 3 Code" <> '' then begin
//             TemptDimSetEnt.Init();
//             TemptDimSetEnt.Validate("Dimension Code", 'ACTIVITY');
//             TemptDimSetEnt.Validate("Dimension Value Code", "Shortcut Dimension 3 Code");
//             TemptDimSetEnt.Insert();
//         end;
//         if "Shortcut Dimension 4 Code" <> '' then begin
//             TemptDimSetEnt.Init();
//             TemptDimSetEnt.Validate("Dimension Code", 'PRODUCT');
//             TemptDimSetEnt.Validate("Dimension Value Code", "Shortcut Dimension 4 Code");
//             TemptDimSetEnt.Insert();
//         end;
//         if "Shortcut Dimension 5 Code" <> '' then begin
//             TemptDimSetEnt.Init();
//             TemptDimSetEnt.Validate("Dimension Code", 'SEGMENTATION');
//             TemptDimSetEnt.Validate("Dimension Value Code", "Shortcut Dimension 5 Code");
//             TemptDimSetEnt.Insert();
//         end;
//         if "Shortcut Dimension 8 Code" <> '' then begin
//             TemptDimSetEnt.Init();
//             TemptDimSetEnt.Validate("Dimension Code", 'SALESMAN');
//             TemptDimSetEnt.Validate("Dimension Value Code", "Shortcut Dimension 8 Code");
//             TemptDimSetEnt.Insert();
//         end;
//         // if "Shortcut Dimension 6 Code" <> '' then begin
//         //     TemptDimSetEnt.Init();
//         //     TemptDimSetEnt.Validate("Dimension Code", 'SEGMENTATION');
//         //     TemptDimSetEnt.Validate("Dimension Value Code", "Shortcut Dimension 6 Code");
//         //     TemptDimSetEnt.Insert();
//         // end;
//         // if "Shortcut Dimension 7 Code" <> '' then begin
//         //     TemptDimSetEnt.Init();
//         //     TemptDimSetEnt.Validate("Dimension Code", 'SEGMENTATION');
//         //     TemptDimSetEnt.Validate("Dimension Value Code", "Shortcut Dimension 7 Code");
//         //     TemptDimSetEnt.Insert();
//         // end;
//         DimSetID := DimMngmnt.GetDimensionSetID(TemptDimSetEnt);
//         "Dimension Set ID" := DimSetID;
//         Message(Format(DimSetID));
//     end;
// }
