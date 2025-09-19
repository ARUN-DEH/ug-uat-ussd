<%@ include file="CommonInclude.jsp"%>
{
	"activateDebitCardSuccessMessage":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	"accountNumber":"<mba:out value="${ValueObject1[account_input2].accountNumber}" entity="ACCOUNTID" />",
	"debitCardNumber":"<mba:out value="${ValueObject3[debitcard]}"  entity="DEBITCARDNO"/>",
	"accountNickName": "<mba:out value="${ValueObject1[account_input2].accountNickName}"  />",
	"remarks":"<mba:out	name="Remarks" object="cache" />",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}