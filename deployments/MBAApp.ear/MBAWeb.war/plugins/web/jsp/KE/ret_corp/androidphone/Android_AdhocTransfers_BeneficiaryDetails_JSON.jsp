<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{	
	<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>	
	<mba:if test="${empty ACCIDX }">
		<mba:set var="ACCIDX" value="0" />
	</mba:if>
					
"fromAccountsList" : [
<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
		{
			"accountNumber": "<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
			"accountNickName": "<mba:out value="${accounts.accountNickName}"/>",
			"accountBalance": "<mba:out value="${fn:replace(accounts.accountBalance,'|',' ')}"/>",
			"subAccountTypeDesc": "<mba:out value="${accounts.subAccountTypeToDescription}"/>",
			"accountIndex": "<mba:out value="${position.index}"/>"
		}${!position.last ? ',' : ''}
</mba:forEach>
],	
						
"networkType" : [
<mba:forEach items="${ValueObject2}" var="cocd" varStatus="position">
{
		"networkTypeDesc": "<mba:out value="${cocd.description}" />",
		"networkTypeCode": "<mba:out value="${cocd.code}" />"
}${!position.last ? ',' : ''}       
</mba:forEach>
],

"holidayList" : [
<mba:forEach items="${HOLIDAY_LIST}" var="cocd" varStatus="position">
{
		"holidayDesc": "<mba:out value="${cocd.description}" />",
		"holidayCode": "<mba:out value="${cocd.code}" />"
}${!position.last ? ',' : ''}       
</mba:forEach>
],
	
"currencyList":[
  <mba:forEach items="${ValueObject4}" var="cocd" varStatus="position">
{
	"currencyDesc":"<mba:out value="${cocd.description}"/>",
    "currencyCode":"<mba:out value="${cocd.code}"/>"			
}${!position.last ? ',' : ''} 
</mba:forEach>
],		
						
"notificationDetailsList":	<mba:out name="notifyChannels" object="cache" />,			

"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"

}
