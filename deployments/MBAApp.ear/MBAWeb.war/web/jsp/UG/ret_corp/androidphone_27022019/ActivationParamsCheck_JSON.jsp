<%@ include file="CommonInclude.jsp" %>
{
<mba:cget name="CARD_TYPE_FOR_USER_VERIFICATION" var="cardType" />
	"flag":"${cardType}",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}

	
