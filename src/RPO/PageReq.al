// page 50217 "Reorder Point Report Request"
// {
//     PageType = Card;
//     ApplicationArea = All;
//     Caption = 'Reorder Point Report Request';

//     layout
//     {
//         area(content)
//         {
//             group(Group)
//             {
//                 field("Item No."; ItemCategories)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Item Category';
//                     TableRelation = "Item Category";
//                 }
//                 field("From Date"; FromDate)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'From Date';
//                 }
//             }
//         }
//     }

//     var
//         ItemCategories: Code[20];
//         ItemCategory: Record "Item Category";
//         FromDate: Date;

//     procedure SetItemCategory(var ItemCategoriesParam: Code[20])
//     begin
//         ItemCategories := ItemCategoriesParam;
//     end;

//     procedure GetItemCategory(): Code[20]
//     begin
//         exit(ItemCategories);
//     end;

//     procedure GetFromDate(): Date
//     begin
//         exit(FromDate);
//     end;
// }