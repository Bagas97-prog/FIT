// table 50212 "Bulk Purchase Request Lines"
// {
//     DataClassification = ToBeClassified;

//     fields
//     {
//         field(1; "Document No."; Code[20])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(2; "Line No."; Integer)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(3; "Type"; Enum "Purchase Line Type")
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(4; "No."; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = if (Type = const(" ")) "Standard Text"
//             else
//             if (Type = const("G/L Account")) "G/L Account" where("Direct Posting" = const(true), "Account Type" = const(Posting), Blocked = const(false))
//             else
//             if (Type = const("G/L Account")) "G/L Account"
//             else
//             if (Type = const("Fixed Asset")) "Fixed Asset"
//             else
//             if (Type = const("Charge (Item)")) "Item Charge"
//             else
//             if (Type = const("Allocation Account")) "Allocation Account"
//             else
//             if (Type = const(Resource)) Resource
//             else
//             if (Type = const(Item)) Item where(Blocked = const(false), "Purchasing Blocked" = const(false))
//             else
//             if (Type = const(Item)) Item where(Blocked = const(false));
//             trigger OnValidate()
//             var
//                 Item: Record Item;
//                 ItemUOM: Record "Item Unit of Measure";
//                 BPRHead: Record "Bulk Purchase Request Header";
//             begin
//                 Description := '';
//                 "Description 2" := '';
//                 "Unit of Measure Code" := '';
//                 "Quantity Order" := 0;
//                 "Quantity To Order" := 0;
//                 "Quantity (Based)" := 0;
//                 "Location Code" := '';
//                 "Unit of Measure Code" := '';
//                 "Qty. per Unit of Measure" := 0;
//                 "Dimension Set ID" := 0;
//                 "Shortcut Dimension 1 Code" := '';
//                 "Shortcut Dimension 2 Code" := '';
//                 "Unit Price" := 0;
//                 "Line Amount" := 0;
//                 Currency := '';
//                 "Shortcut Dimension 3 Code" := '';
//                 "Shortcut Dimension 4 Code" := '';
//                 "Shortcut Dimension 5 Code" := '';
//                 "Shortcut Dimension 6 Code" := '';
//                 "Shortcut Dimension 7 Code" := '';
//                 "Shortcut Dimension 8 Code" := '';
//                 if "No." <> '' then begin
//                     Item.Reset();
//                     Item.SetRange("No.", "No.");
//                     Item.FindFirst();
//                     Description := Item.Description;
//                     "Description 2" := Item."Description 2";
//                     "Unit of Measure Code" := Item."Base Unit of Measure";
//                     ItemUOM.Reset();
//                     ItemUOM.SetRange("Item No.", "No.");
//                     ItemUOM.SetRange(Code, "Unit of Measure Code");
//                     ItemUOM.FindFirst();
//                     "Qty. per Unit of Measure" := ItemUOM."Qty. per Unit of Measure";
//                     BPRHead.Reset();
//                     BPRHead.SetRange("No.", "Document No.");
//                     BPRHead.FindFirst();
//                     "Location Code" := BPRHead."Location Code";
//                     Currency := BPRHead."Currency Code";
//                     "Shortcut Dimension 8 Code" := BPRHead."Shortcut Dimension 8 Code";
//                     "Shortcut Dimension 1 Code" := BPRHead."Global Dimension 1 Code";
//                     "Shortcut Dimension 2 Code" := BPRHead."Global Dimension 2 Code";
//                     "Shortcut Dimension 3 Code" := BPRHead."Shortcut Dimension 3 Code";
//                     "Shortcut Dimension 4 Code" := BPRHead."Shortcut Dimension 4 Code";
//                     "Dimension Set ID" := BPRHead."Dimension Set ID";
//                 end;
//             end;
//         }
//         field(5; "Description"; Text[250])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(6; "Description 2"; Text[250])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(7; "Quantity Order"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//             trigger OnValidate()
//             begin
//                 if (("Unit Price" <> 0) AND ("Quantity Order" <> 0)) then begin
//                     "Line Amount" := "Unit Price" * "Quantity Order";
//                 end;
//             end;
//         }
//         field(9; "Quantity To Order"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(10; "Quantity (Based)"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(11; "Location Code"; Code[10])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = Location;
//         }
//         field(12; "Qty. Taken in P.O."; Decimal)
//         {
//             FieldClass = FlowField;
//             CalcFormula = sum("Purchase Line".Quantity where("Document Type" = const(Order), "BPR No." = field("Document No."), "BPR Line No." = field("Line No.")));
//         }
//         field(14; "Invoiced Qty"; Decimal)
//         {
//             FieldClass = FlowField;
//             CalcFormula = sum("Purchase Line"."Qty. Invoiced (Base)" where("Document Type" = const(Order), "BPR No." = field("Document No."), "BPR Line No." = field("Line No.")));
//         }
//         field(15; "Qty. Received"; Decimal)
//         {
//             FieldClass = FlowField;
//             CalcFormula = sum("Purchase Line"."Qty. Received (Base)" where("Document Type" = const(Order), "BPR No." = field("Document No."), "BPR Line No." = field("Line No.")));
//         }
//         field(22; "Unit of Measure Code"; Code[10])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Item Unit of Measure".Code where("Item No." = field("No."));
//             trigger OnValidate()
//             var
//                 ItemUOM: Record "Item Unit of Measure";
//             begin
//                 ItemUOM.Reset();
//                 ItemUOM.SetRange("Item No.", "No.");
//                 ItemUOM.SetRange(Code, "Unit of Measure Code");
//                 ItemUOM.FindFirst();
//                 "Qty. per Unit of Measure" := ItemUOM."Qty. per Unit of Measure";
//             end;
//         }
//         field(23; "Qty. per Unit of Measure"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(26; "Dimension Set ID"; Integer)
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Set Entry";
//         }
//         field(27; "Shortcut Dimension 1 Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Value";
//         }
//         field(28; "Shortcut Dimension 2 Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Value";
//         }
//         field(70; "Unit Price"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//             trigger OnValidate()
//             begin
//                 if (("Unit Price" <> 0) AND ("Quantity Order" <> 0)) then begin
//                     "Line Amount" := "Unit Price" * "Quantity Order";
//                 end;
//             end;
//         }
//         field(71; "Line Amount"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(72; "Currency"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = Currency;
//         }
//         field(75; "Shortcut Dimension 8 Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Value";
//         }
//         field(76; "Shortcut Dimension 3 Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Value";
//         }
//         field(77; "Shortcut Dimension 4 Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Value";
//         }
//         field(78; "Shortcut Dimension 5 Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Value";
//         }
//         field(79; "Shortcut Dimension 6 Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Value";
//         }
//         field(80; "Shortcut Dimension 7 Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Value";
//         }
//         field(81; "Shortcut Dimension 9 Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = "Dimension Value";
//         }
//     }
//     keys
//     {
//         key(PK; "Document No.", "Line No.")
//         {
//             Clustered = true;
//         }
//     }
// }