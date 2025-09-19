<%@ include file="CommonInclude.jsp" %>
{
	
"chequeRequestResponse":"<mba:out name="SUCCESS_MESSAGE_CHK" object="cache"/>",
	"accountNo":"<mba:out name="AccountIDCHK" object="cache" entity="ACCOUNTID"/>",
	"noOfChequeLeaves":"<mba:out name="Leaves" object="cache"/>",
	"accountToBeCharged":"<mba:out name="ChargeAccountIDCHK" object="cache" entity="ACCOUNTID"/>",		
	"name":"<mba:out name="AddresseeName" object="cache"/>",
	"address1":"<mba:out name="Address1" object="cache"/>",
	"address2":"<mba:out name="Address2" object="cache"/>",
	"address3":"<mba:out name="Address3" object="cache"/>",
	"address4":"<mba:out name="Address4" object="cache"/>",
					
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"

}