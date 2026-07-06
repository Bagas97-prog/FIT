// codeunit 50206 "OAuth Test Helper"
// {
//     local procedure GetAccessToken(): Text
//     var
//         Client: HttpClient;
//         Content: HttpContent;
//         Headers: HttpHeaders;
//         Response: HttpResponseMessage;
//         ResponseText: Text;
//         Json: JsonObject;
//         TokenJson: JsonToken;
//         Token: Text;
//         Url: Text;
//         Body: Text;
//     begin
//         Url := 'https://login.microsoftonline.com/7938a26f-f5d2-4a5d-bd45-7d7212d1cba0/oauth2/v2.0/token';

//         Body :=
//           'client_id=6dec9e58-c4f7-4ad7-8fe2-24bfde7c3be6' +
//           '&scope=https://api.businesscentral.dynamics.com/.default' +
//           '&client_secret=wnU8Q~hdFh~d9lza-TjMzBxIqTHz2nqgRU52oa-w' +
//           '&grant_type=client_credentials';

//         Content.WriteFrom(Body);
//         Content.GetHeaders(Headers);
//         Headers.Remove('Content-Type');
//         Headers.Add('Content-Type', 'application/x-www-form-urlencoded');

//         if not Client.Post(Url, Content, Response) then
//             Error('Failed to call OAuth endpoint');

//         Response.Content().ReadAs(ResponseText);

//         if not Response.IsSuccessStatusCode() then
//             Error('Failed to get token:\n%1', ResponseText);

//         Json.ReadFrom(ResponseText);

//         if Json.Get('access_token', TokenJson) then
//             Token := TokenJson.AsValue().AsText()
//         else
//             Error('access_token not found in response');

//         exit(Token);
//     end;

//     procedure GetCustomerNoFromApi()
//     var
//         Client: HttpClient;
//         Request: HttpRequestMessage;
//         Response: HttpResponseMessage;
//         ResponseText: Text;
//         AccessToken: Text;
//         RequestHeaders: HttpHeaders;
//         Json: JsonObject;
//         ValueToken: JsonToken;
//         ValueArray: JsonArray;
//         FirstItem: JsonToken;
//         ItemObj: JsonObject;
//         CustomerToken: JsonToken;
//         CustomerNo: Text;

//         Url: Text;
//     begin
//         Url := 'https://api.businesscentral.dynamics.com/v2.0/7938a26f-f5d2-4a5d-bd45-7d7212d1cba0/Sandbox060226/api/Bagas/IT/v1.0/SalesLimit?company=PT.%20BST&$filter=CustomerNo eq ''JBI-0145'' and Principal eq ''HFI''';
//         AccessToken := GetAccessToken();
//         Request.Method := 'GET';
//         Request.SetRequestUri(Url);
//         Request.GetHeaders(RequestHeaders);
//         RequestHeaders.Add('Authorization', 'Bearer ' + AccessToken);
//         RequestHeaders.Add('Accept', 'application/json');
//         if not Client.Send(Request, Response) then
//             Error('Failed to call API');
//         Response.Content().ReadAs(ResponseText);
//         if not Response.IsSuccessStatusCode() then
//             Error('API Error:\n%1', ResponseText);
//         Json.ReadFrom(ResponseText);
//         if not Json.Get('value', ValueToken) then
//             Error('value not found');
//         ValueArray := ValueToken.AsArray();
//         if ValueArray.Count() = 0 then
//             Error('No data found');
//         ValueArray.Get(0, FirstItem);
//         ItemObj := FirstItem.AsObject();
//         if not ItemObj.Get('CustomerNo', CustomerToken) then
//             Error('CustomerNo not found');
//         CustomerNo := CustomerToken.AsValue().AsText();
//         Message('Customer No: %1', CustomerNo);
//     end;

//     procedure GetCustomerNoFromApi2()
//     var
//         Client: HttpClient;
//         Request: HttpRequestMessage;
//         Response: HttpResponseMessage;
//         ResponseText: Text;
//         AccessToken: Text;
//         RequestHeaders: HttpHeaders;
//         Json: JsonObject;
//         ValueToken: JsonToken;
//         ValueArray: JsonArray;
//         FirstItem: JsonToken;
//         ItemObj: JsonObject;
//         CustomerToken: JsonToken;
//         CustomerNo: Text;
//         i: Integer;
//         ResultText: Text;

//         Url: Text;
//     begin
//         ResultText := '';
//         Url := 'https://api.businesscentral.dynamics.com/v2.0/7938a26f-f5d2-4a5d-bd45-7d7212d1cba0/Sandbox060226/api/Bagas/IT/v1.0/SalesLimit?company=PT.%20BST&$filter=CustomerNo eq ''JBI-0145''';
//         AccessToken := GetAccessToken();
//         Request.Method := 'GET';
//         Request.SetRequestUri(Url);
//         Request.GetHeaders(RequestHeaders);
//         RequestHeaders.Add('Authorization', 'Bearer ' + AccessToken);
//         RequestHeaders.Add('Accept', 'application/json');
//         if not Client.Send(Request, Response) then
//             Error('Failed to call API');
//         Response.Content().ReadAs(ResponseText);
//         if not Response.IsSuccessStatusCode() then
//             Error('API Error:\n%1', ResponseText);
//         Json.ReadFrom(ResponseText);
//         if not Json.Get('value', ValueToken) then
//             Error('value not found');
//         ValueArray := ValueToken.AsArray();
//         if ValueArray.Count() = 0 then
//             Error('No data found');
//         // ValueArray.Get(0, FirstItem);
//         // ItemObj := FirstItem.AsObject();
//         // if not ItemObj.Get('CustomerNo', CustomerToken) then
//         //     Error('CustomerNo not found');
//         // CustomerNo := CustomerToken.AsValue().AsText();
//         // Message('Customer No: %1', CustomerNo);
//         for i := 0 to ValueArray.Count() - 1 do begin
//             ValueArray.Get(i, FirstItem);
//             ItemObj := FirstItem.AsObject();

//             if ItemObj.Get('Principal', CustomerToken) then begin
//                 CustomerNo := CustomerToken.AsValue().AsText();

//                 if ResultText = '' then
//                     ResultText := CustomerNo
//                 else
//                     ResultText := ResultText + ',' + CustomerNo;
//             end;
//         end;
//         Message('Customer No: %1', ResultText);
//     end;

// }