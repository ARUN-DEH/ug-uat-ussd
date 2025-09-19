<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
{

	"filteredAccountsList": <mba:out value="${FILTERED_ACCOUNTS_LIST}"/>,

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}