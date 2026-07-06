// pageextension 50216 "Location List 2" extends "Location List"
// {
//     actions
//     {
//         addlast(Processing)
//         {
//             action(GetOAuthToken)
//             {
//                 ApplicationArea = All;
//                 Caption = 'Get OAuth Token';
//                 Image = Key;

//                 trigger OnAction()
//                 var
//                     OAuthHelper: Codeunit "OAuth Test Helper";
//                 begin
//                     OAuthHelper.GetCustomerNoFromApi2();
//                 end;
//             }
//         }
//     }
// }