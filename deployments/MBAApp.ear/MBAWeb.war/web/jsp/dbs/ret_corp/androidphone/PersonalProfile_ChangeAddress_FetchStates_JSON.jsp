<%@ include file="CommonInclude.jsp"%>
{

"stateFetch":"Y",
"activeTab":"<mba:out name="activeTab" object="cache"/>",
"country":"<mba:out value="${country}"/>",
"stateArray":<mba:out value="${stateArray}"/>,


 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
 "mbParam":"<mba:mbparam/>"

}