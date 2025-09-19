<%@ include file="CommonInclude.jsp" %>
{
		
	 "creditcardChangeLimitResponse":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	 
	 
	  "cardNo":"<mba:out name="CARD_NO" object="cache" entity="CREDITCARDNO"/>",
	 "newLimit":"<mba:out name="NEWLIMIT" object="cache" />",
	 "remarks":"<mba:out name="REMARKS" object="cache" />",
	 
	 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	 "mbParam":"<mba:mbparam/>"
}