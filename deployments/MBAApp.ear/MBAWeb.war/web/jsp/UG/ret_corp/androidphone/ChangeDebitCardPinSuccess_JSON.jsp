<%@ include file="CommonInclude.jsp"%>
{
	"changeDebitCardPinSuccessMessage":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	"accountNumber": "<mba:out value="${ValueObject1[account_input2].accountNumber}" entity="ACCOUNTID" />",
	
		<mba:set var="accountDetails" value="${ValueObject1[account_input2]}"/>  
    "accountNickname":"${accountDetails.accountNickName}",
	"debitCardNumber":"<mba:out value="${ValueObject3[debitcard] }"  entity="DEBITCARDNO"/>",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}