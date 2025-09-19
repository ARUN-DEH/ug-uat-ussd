<%@ include file="CommonInclude.jsp" %>
{

<mba:set var="SelfenrollOnlineDetails" value="${USERDEATILSVO}"></mba:set>
    
"firstName":"<mba:out value="${SelfenrollOnlineDetails.firstName}"/>",
"middleName":"<mba:out value=" "/><mba:out value="${SelfenrollOnlineDetails.middleName}"/>",
"lastName":"<mba:out value=" "/><mba:out value="${SelfenrollOnlineDetails.lastName}"/>",
"customerId":"<mba:out value="${SelfenrollOnlineDetails.customerId}"/>",
"accountId":"<mba:out value="${SelfenrollOnlineDetails.accountId}"/>",
"gender":"<mba:out value="${SelfenrollOnlineDetails.gender}"/>",
"dob":"<mba:out value="${SelfenrollOnlineDetails.dob}"/>",
"mobileNumber":"<mba:out value="${SelfenrollOnlineDetails.mobileNumber}"/>",
"emailId":"<mba:out value="${SelfenrollOnlineDetails.emailId}"/>",

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}