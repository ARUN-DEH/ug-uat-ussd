<%@ include file="CommonInclude.jsp" %>
{

	
			"successMessage":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
			"prepaidCardNo":"<mba:out value="${CREDIT_CARD_VO[CARDNO].accId}" entity="CREDITCARDNO" />",
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
}