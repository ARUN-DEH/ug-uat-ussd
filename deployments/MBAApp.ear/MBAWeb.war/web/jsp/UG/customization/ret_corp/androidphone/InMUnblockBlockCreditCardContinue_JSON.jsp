<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{

						
					
					 "auth":"<mba:authorization/>",
					 <jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
					 "requestMode":"${REQUEST_MODE_FLAG}",

					 <mba:choose>
					<mba:when test="${NORULES eq 'N'}">
					
					<mba:set var="selectedRule" value="${WFRULE[0]}"></mba:set>  
	
					"ruleAuthority": [{
                       "rules": [{
                                       "ruleId": "<mba:out value="${selectedRule.ruleId}"></mba:out>",
                                       "ruleValue": "<mba:out value="${selectedRule.ruleAuthority}"></mba:out>",
                                       "noOfApprovers": "<mba:out value="${selectedRule.noOfApprovers}"></mba:out>",
                                       "followHierarchy": "<mba:out value="${selectedRule.followHierarchyFlag}"></mba:out>"
                       }]
					}],
						
	
					"userRoleDetails":[
					<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
					{						
						<mba:choose>
						<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">					
							"roleDetailDesc":"<mba:out value="${roleDetails[0].roleDesc}" />",
						</mba:when>
						<mba:otherwise>
							"roleDetailDesc":"Select User",
						</mba:otherwise>
						</mba:choose>
			
			
					"userRole":[
					{
						"userId":"ALL",
						"userRoleDesc":"ALL ROLE",
						"userIdValue":"ALL"
					},
					<mba:forEach items="${roleDetails}" var="role" varStatus="position">
					{
						<mba:choose>
						<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
							"userId":"<mba:out value="${role.userId}" />",
						</mba:when>
						<mba:otherwise>
							"userId":"<mba:out value="${role.userId}-${role.roleDesc}" />",
							"userRoleDesc":"<mba:out value="${role.roleDesc}" />",
						</mba:otherwise>
						</mba:choose>

				  "userIdValue":"<mba:out value="${role.userId}" />"
				}			
				
				${!position.last ? ',' : ''}
			</mba:forEach>
			]
			}
			${!rowCounter.last ? ',' : ''}
			</mba:forEach>
			],
			</mba:when>
			</mba:choose>
			
			"confirmPageData" : [
			          <mba:cget var="fromCCDetails" name="fromCCDetails"/>
						<mba:choose>
							<mba:when test="${fromCCDetails eq 'false'}">							  
                               "ID_CREDIT_CARD:<mba:out value="${creditCardlist[creditcard] }" entity="CREDITCARDNO" />",
							</mba:when>
							<mba:otherwise>
							  "ID_CREDIT_CARD:<mba:out name="creditcard" object="cache" entity="CREDITCARDNO" />",
							</mba:otherwise>
						</mba:choose>
			         
					 <mba:cget var="IdType" name="Cardtype"/>
                     <mba:set var="IdDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'BLUB',IdType)}" />
                     "ID_CARDTYPE:${IdDesc}",					     
	                 <%-- "ID_REASON:<mba:out name="remarks" object="cache"/>", --%>
					
					], 
					 
					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					"mbParam":"<mba:mbparam/>"
}