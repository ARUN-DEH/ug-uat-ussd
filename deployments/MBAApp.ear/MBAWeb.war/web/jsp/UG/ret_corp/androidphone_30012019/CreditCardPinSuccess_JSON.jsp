<%@ include file="CommonInclude.jsp"%>
{
	"message":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	"cardNumber":"<mba:out name="CREDITCARDACCT" object="cache" entity="CREDITCARDNO"/>",
	"remarks":"<mba:out	name="Remarks" object="cache" />",

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}