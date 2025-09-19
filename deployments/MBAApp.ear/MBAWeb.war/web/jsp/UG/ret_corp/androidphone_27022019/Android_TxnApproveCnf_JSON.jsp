<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

<mba:set var="selectedRule" value="${TXNRULE}"></mba:set>

{

"noOfDropDown":"<mba:out name="noOfDropDowns" object="cache" />",

"roleDetailsList":[
	
	<mba:choose>
			<mba:when test="${empty(ROLE_DETAILS)}">
			</mba:when>
			<mba:otherwise>
	
	<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
	{
						<mba:choose>
							<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
								<mba:set var="roleDesignation" value="${roleDetails[0].roleDesc}"></mba:set>
							</mba:when>
							 <mba:otherwise>
				 				<mba:set var="roleDesignation" value="Select User"></mba:set>
				 			</mba:otherwise>
						</mba:choose>
						
						
								"roleDesc":"${roleDesignation}",
							
						
						<mba:set var="index" value="${rowCounter.index}"></mba:set>
						<mba:choose>
								<mba:when test="${fn:split(selectedRule.nextApproverType,'|')[index+1]  eq 'U'}">
						"selectedApproverId":"<mba:out value="${fn:split(selectedRule.nextApproverId,'|')[index+1] }"/>",
						</mba:when>
						<mba:otherwise>
						"selectedApproverId":"",
						</mba:otherwise>
						</mba:choose>
						
						"${roleDesignation}":[
						{
							"User":"ALL"
						},
						<mba:forEach items="${roleDetails}" var="role" varStatus="position">
						{
							<mba:choose>
								<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
									"User":"<mba:out value="${role.userId}"/>",
									"OtherUserDetails":"<mba:out value="${role.userName}"/>|<mba:out value="${role.userAvailability}"/>"
								</mba:when>
								 <mba:otherwise>
				 					"User":"<mba:out value="${role.userId}"/>-<mba:out value="${role.roleDesc}"/>",
				 					"OtherUserDetails":"<mba:out value="${role.userName}"/>|<mba:out value="${role.userAvailability}"/>"
				 				</mba:otherwise>
							</mba:choose>
						}${position.last?'':','}
						</mba:forEach>
						]
	}${rowCounter.last?'':','}
	</mba:forEach>
	</mba:otherwise>	
</mba:choose>		
],

"auth":"<mba:authorization/>",
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

				
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"

}