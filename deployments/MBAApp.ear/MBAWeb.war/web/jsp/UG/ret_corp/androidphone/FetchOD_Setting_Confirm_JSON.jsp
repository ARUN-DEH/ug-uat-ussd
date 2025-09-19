<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

"accountsList":[
	<mba:forEach items="${updatedOverdraftlist}" var="variable" varStatus="position">
	<c:set var="status" value="${cfn:split(variable.value,'|')[1]}" />
		<mba:choose>					
			<mba:when test='${position.last}'>
				{			
					"accountNumber":"<mba:out value="${variable.key}" entity="ACCOUNTID" />",
					"amount":"${cfn:split(variable.value,'|')[0]}",
					"enabled":"${status}"
				}
			</mba:when>
			<mba:otherwise>
				{			
					"accountNumber":"<mba:out value="${variable.key}" entity="ACCOUNTID" />",
					"amount":"${cfn:split(variable.value,'|')[0]}",
					"enabled":"${status}"
				},
			</mba:otherwise>
		</mba:choose>
	</mba:forEach>
	],
	
	"auth":"<mba:authorization/>",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
	
}