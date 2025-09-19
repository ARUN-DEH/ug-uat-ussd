<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

<mba:set var="selectedRule" value="${TXNRULEDETAILS}"></mba:set>

<mba:set var="approvalDetails" value="${TXNAPPROVALDETAILS}"></mba:set>

{

"noOfDropDown":"<mba:out name="NoOfPendingApprovers" object="cache" />",

"roleDetailsList":[
	
	<mba:choose>
			<mba:when test="${empty(ROLE_DETAILS)}">
			</mba:when>
			<mba:otherwise>
	
	<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
	{
						<mba:choose>
							<mba:when test="${selectedRule.ISHIERARCHICAL eq 'Y'}">
								<mba:set var="roleDesignation" value="${roleDetails[0].ROLEDESCRIPTION}"></mba:set>
							</mba:when>
							 <mba:otherwise>
				 				<mba:set var="roleDesignation" value="Select User"></mba:set>
				 			</mba:otherwise>
						</mba:choose>
						
						
								"roleDesc":"${roleDesignation}",
							
						
						<mba:set var="index" value="${rowCounter.index}"></mba:set>
						<mba:choose>
								<mba:when test="${fn:split(approvalDetails.REMAININGAPPROVERSTYPE,'|')[index+1]  eq 'U'}">
						"selectedApproverId":"<mba:out value="${fn:split(approvalDetails.REMAININGAPPROVERIDS,'|')[index+1] }"/>",
						</mba:when>
						<mba:otherwise>
						"selectedApproverId":"",
						</mba:otherwise>
						</mba:choose>
						
						"${roleDesignation}":[
						<mba:forEach items="${roleDetails}" var="role" varStatus="position">
						{
							<mba:choose>
								<mba:when test="${selectedRule.ISHIERARCHICAL eq 'Y'}">
									"User":"<mba:out value="${role.USERID}"/>",
									"OtherUserDetails":"<mba:out value="${role.FIRSTNAME}"/> <mba:out value="${role.LASTNAME}"/>|<mba:out value="${role.USERAVAILABILITY}"/>"
								</mba:when>
								 <mba:otherwise>
				 					"User":"<mba:out value="${role.USERID}"/>-<mba:out value="${role.ROLEDESCRIPTION}"/>",
				 					"OtherUserDetails":"<mba:out value="${role.FIRSTNAME}"/> <mba:out value="${role.LASTNAME}"/>|<mba:out value="${role.USERAVAILABILITY}"/>"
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