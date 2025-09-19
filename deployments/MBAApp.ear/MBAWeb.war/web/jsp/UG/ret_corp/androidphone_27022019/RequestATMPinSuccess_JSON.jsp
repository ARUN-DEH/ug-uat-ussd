<%@ include file="CommonInclude.jsp"%>
{
	"message":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	"accountNumber": "<mba:out value="${ValueObject1[account_input_atmpin].accountNumber}" entity="ACCOUNTID" />",
	"accountNickname":"<mba:out value="${ValueObject1[account_input_atmpin].accountNickName}" />",
	"debitCardNumber":"<mba:out	name="card_number_input_atm" object="cache" entity="DEBITCARDNO"/>",
	"reasonForReissue":"${PINR[reason_input_atmpin].description }",
	"remarks":"<mba:out	name="Remarks" object="cache" />",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}