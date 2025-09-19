<%@ include file="CommonInclude.jsp" %>
{
	"linkCreditCardSuccessResponse":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	"cardNo":"<mba:out name="CARDNO" object="cache"/>",
    "mailingAddress":"<mba:out name="MADDR" object="cache" />",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
			