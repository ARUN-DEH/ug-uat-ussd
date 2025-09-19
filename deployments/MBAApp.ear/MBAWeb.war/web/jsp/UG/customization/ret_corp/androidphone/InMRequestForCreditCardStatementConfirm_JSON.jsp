<%@ include file="CommonInclude.jsp" %>
{
	
	          
	                 
	 "confirmPageData" : [
	 
	 "ID_CREDIT_CARD:<mba:out value="${creditCardlist[creditcard] }"  entity="CARD_NUMBER"/>",
	 <mba:cget var="branchIndex" name="branch"/>
     <mba:cget var="BranchVO" name="ValueObject7"/>
     <mba:set var="selectedBranchList" value="${BranchVO[branchIndex]}"/>
	 "ID_BRANCH:<mba:out value="${ selectedBranchList.branchName}"/>",
	 "ID_FROM_DATE":<mba:out name="fromdate" object="cache"/>",
	 "ID_TO_DATE":<mba:out name="todate" object="cache"/>",
	 
	 <mba:cget var="IdType" name="idProof"/>
       <mba:set var="IdDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'IDT',IdType)}" />
	 <mba:if test="${isCollectByOthers eq 'true'}">
	 "ID_COLLECTORS_NAME:<mba:out name="customerName" object="cache"/>",			              
	 "ID_COLLECTOR_IDDEATILS:${IdDesc}/<mba:out name="idNumber" object="cache"/>"
			           </mba:if>  
	 
	
	 
	
	 ],
						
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
	 
	 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	 "mbParam":"<mba:mbparam/>"
			
}
	
			
                       