<%@ include file="CommonInclude.jsp" %>
{
					
     <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_ONLINE']}" />
	 <c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_OFFLINE']}" />
	 <mba:cget var="limitType" name="limitType"/>
	 "confirmPageData" : [
	 "ID_CREDIT_CARD:<mba:out name="CARD_NO" object="cache" />",
	 "ID_NEW_LIMIT:<mba:out name="NEWLIMIT" object="cache" />",
	 "ID_REMARKS:<mba:out name="REMARKS" object="cache" />",
	 <mba:if test="${limitType eq 'TMP'}">
	  "ID_LIMIT_TYPE: Temporary"
	 </mba:if>
	 <mba:if test="${limitType eq 'PMT'}">
	  "ID_LIMIT_TYPE: Permanent"
	 </mba:if>
	 ],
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
						
	  "auth":"<mba:authorization/>",
	  <jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	 "mbParam":"<mba:mbparam/>"
			
}
	
			
                       