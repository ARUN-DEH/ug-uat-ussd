<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

"accountsList":[
	<mba:forEach items="${OVERDRAFTMAP}" var="variable" varStatus="position">
		<mba:choose>					
			<mba:when test='${position.last}'>
				{			
					"accountNumber":"<mba:out value="${variable.key}" entity="ACCOUNTID" />",
					"amount":"<mba:out value="${cfn:split(variable.value,'|')[0]}"  />",
					<mba:set var="index" value="${cfn:split(variable.value,'|')[2]}" />
					"index":"${index}",
					<mba:set var="status" value="${cfn:split(variable.value,'|')[1]}" />
					<mba:if test="${status == 'Y'}">
					"selected":"1"
					</mba:if>
					<mba:if test="${status == 'N'}">
					"selected":"0"
					</mba:if>
				}
			</mba:when>
			<mba:otherwise>
				{			
					"accountNumber":"<mba:out value="${variable.key}" entity="ACCOUNTID" />",
					"amount":"<mba:out value="${cfn:split(variable.value,'|')[0]}"  />",
					<mba:set var="index" value="${cfn:split(variable.value,'|')[2]}" />
					"index":"${index}",
					<mba:set var="status" value="${cfn:split(variable.value,'|')[1]}" />
					<mba:if test="${status == 'Y'}">
					"selected":"1"
					</mba:if>
					<mba:if test="${status == 'N'}">
					"selected":"0"
					</mba:if>
				},
			</mba:otherwise>
		</mba:choose>
	</mba:forEach>
	],
	
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
	
}