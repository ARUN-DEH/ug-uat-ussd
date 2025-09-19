<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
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
		"accountType": "<mba:out value="${accounts.accountType}"/>",
		"accountBalance": "<mba:out value="${fn:replace(accounts.accountBalance,'|',' ')}"/>",
		"subAccountTypeDesc": "<mba:out value="${accounts.subAccountTypeToDescription}"/>",
		"accountIndex": "<mba:out value="${position.index}"/>"
}${!position.last ? ',' : ''}
</mba:forEach>
],	

"adhocBiller":"<mba:out name="ADHOC_BILLER" object="cache"/>",
												
"billerFields":[
<mba:forEach items="${ValueObject3}" var="billerFields" varStatus="rowCounter">
{
	"billerFieldsKey":"<mba:out value="${billerFields.key}"/>",
	"billerFieldsTagType":"<mba:out value="${billerFields.value.tagType}"/>",
	"billerFieldsTagSize":"<mba:out value="${billerFields.value.tagSize}"/>"
}${!rowCounter.last ? ',' : ''}
</mba:forEach>
],
				
"networkType" : [
<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
{
		"networkTypeDesc": "<mba:out value="${cocd.description}"/>",
		"networkTypeCode": "<mba:out value="${cocd.code}"/>"
}${!position.last ? ',' : ''}
</mba:forEach>
],
											
"currencyList":[
 <mba:forEach items="${ValueObject7}" var="cocd" varStatus="position">
{
		"currencyDesc":"<mba:out value="${cocd.description}"/>",
        "currencyCode":"<mba:out value="${cocd.code}"/>"
			
}${!position.last ? ',' : ''}
</mba:forEach>
],
"frequencyType" : [
			<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
			<mba:choose>
				<mba:when test='${position.first}'>
			{
									
							"frequencyTypeDesc": "One Time",
							"frequencyTypeCode": "O"
			}
			</mba:when>
				<mba:otherwise>
				{
										
							"frequencyTypeDesc": "<mba:out value="${cocd.description}" />",
							"frequencyTypeCode": "<mba:out value="${cocd.code}" />"
				}
			</mba:otherwise>
			${!position.last ? ',' : ''}
			</mba:choose>
			</mba:forEach>
			],
			
			"holidayList" : [
			<mba:choose>
			<mba:forEach items="${ValueObject6}" var="cocd" varStatus="position" >
			{
				"holidayDesc": "<mba:out value="${cocd.description}" />",
				"holidayCode": "<mba:out value="${cocd.code}" />"
			}${!position.last ? ',' : ''}
			</mba:forEach>
			</mba:choose>
			],
												
"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
				
}