<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

"userAlertRegFlag":"<mba:out value="${userAlertRegFlag}"/>",
"DND_Enabled":"<mba:out value="${DND_Enabled}"/>",
"cocdDNDSettingsTimeDropdown":<mba:out value="${cocdDNDSettingsTimeDropdown}"/>,
	
"fromTime":"<mba:out value="${fromTime}"/>",
"toTime":"<mba:out value="${toTime}"/>",

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"


}





















