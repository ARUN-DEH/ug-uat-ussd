<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

{

"message":"<mba:out name="messageDesc" object="cache"/>",
"AccountNumber": "<mba:out name="AccountId" object="cache"/>",
"FirstName": "<mba:out name="FirstName"	object="cache"/>",
"LastName": "<mba:out name="LastName" object="cache" />",
"DateOfBirth": "<mba:out name="DateOfBirth" object="cache" />",
"EmailId": "<mba:out name="EmailId" object="cache" />",
"MobileNumber": "<mba:out name="MobileNumber"	object="cache"/>",
"CommunicationAddress": "<mba:out name="CommunicationAddress" object="cache" />",
"City": "<mba:out name="City" object="cache" />",
"State": "<mba:out name="State" object="cache" />",
"Country": "<mba:out name="Country"	object="cache" />",
"PostalCode": "<mba:out name="PostalCode"	object="cache" />",
"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"

}