<%@ include file="CommonInclude.jsp" %>
{


				"fromAccount":"<mba:out name="FROM_ACCOUNT" object="cache" entity="ACCOUNTID"/>",
				
				"toAccount":"<mba:out name="TO_ACCOUNT" object="cache"/>",
					
				"enteredAmount":"<mba:out name="AMT_CUR_DISP" object="cache" />",
					
					
				"frequency":"<mba:out name="REC_FREQ_DISPLAY" object="cache" />",
					
				"nDays":"<mba:out name="REC_NDAYS" object="cache" />",
					
			
				"txnDate":"<mba:out name="TXN_DATE_DISPLAY" object="cache" />",
					
				
				"instalments":"<mba:out name="REC_INSTLMNT" object="cache" />",
					

				"holidays":"<mba:out name="HOL_CRIT_DISPLAY" object="cache" />",
					
				"remarks":"<mba:out name="REMARKS" object="cache" />",
				

						<mba:choose>
		<mba:when test="${NORULES eq 'N'}">
	
	
	"ruleAuthority":[{
					"rules":[
				<mba:forEach items="${WFRULE}" var="rule" varStatus="position">
					<mba:choose>
					<mba:when test='${position.last}'>
						{
				
						"ruleId":"<mba:out value="${rule.ruleId}"/>",							
						"ruleValue":"<mba:out value="${rule.ruleAuthority}"/>",
						"noOfApprovers":"<mba:out value="${rule.noOfApprovers}"/>",
						"followHierarchy":"<mba:out value="${rule.followHierarchyFlag}"/>"

						}
					</mba:when>
					<mba:otherwise>
						{
						
						"ruleId":"<mba:out value="${rule.ruleId}"/>",							
						"ruleValue":"<mba:out value="${rule.ruleAuthority}"/>",
						"noOfApprovers":"<mba:out value="${rule.noOfApprovers}"/>",
						"followHierarchy":"<mba:out value="${rule.followHierarchyFlag}"/>"
						
						},
					</mba:otherwise>				
					</mba:choose>										
				</mba:forEach>
				]
			}],
	<mba:set var="selectedRule" value="${WFRULE[0]}"></mba:set>
	
	"userRoleDetails":[
	<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
	<mba:choose>
				<mba:when test='${rowCounter.last}'>
				{
						
			<mba:choose>
				<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">					
					"roleDetailDesc":"<mba:out value="${roleDetails[0].roleDesc}" />",
				</mba:when>
				 <mba:otherwise>
				 	"roleDetailDesc":"Select User",
				 	"selectUser":"Select User",
				 </mba:otherwise>
			</mba:choose>

			"userRole":[
			{
					"userId":"ALL",
				 	"userRoleDesc":"ALL ROLE",
				  	"userIdValue":"ALL"
				},
			<mba:forEach items="${roleDetails}" var="role" varStatus="position">
			<mba:choose>
				<mba:when test='${position.last}'>
				{
									<mba:choose>
				<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
					"userId":"<mba:out value="${role.userId}"/>",
				</mba:when>
				 <mba:otherwise>
				 	"userId":"<mba:out value="${role.userId}-${role.roleDesc}"/>",
				 	"userRoleDesc":"<mba:out value="${role.roleDesc}"/>",
				 </mba:otherwise>
			</mba:choose>

				  	"userIdValue":"<mba:out value="${role.userId}"/>"

				}
				</mba:when>
				<mba:otherwise>
				{
							<mba:choose>
				<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
					"userId":"<mba:out value="${role.userId}"/>",
				</mba:when>
				 <mba:otherwise>
				 	"userId":"<mba:out value="${role.userId}-${role.roleDesc}"/>",
				 	"userRoleDesc":"<mba:out value="${role.roleDesc}"/>",
				 </mba:otherwise>
			</mba:choose>

				  	"userIdValue":"<mba:out value="${role.userId}"/>"
				},
				</mba:otherwise>				
				</mba:choose>
	
			</mba:forEach>
			]

				}
				</mba:when>
				<mba:otherwise>
				{
					
			<mba:choose>
				<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">					
					"roleDetailDesc":"<mba:out value="${roleDetails[0].roleDesc}" />",
				</mba:when>
				 <mba:otherwise>
				 	"roleDetailDesc":"Select User",
				 	"selectUser":"Select User",
				 </mba:otherwise>
			</mba:choose>
			
			
			"userRole":[
			{
					"userId":"ALL",
				 	"userRoleDesc":"ALL ROLE",
				  	"userIdValue":"ALL"
				},
			<mba:forEach items="${roleDetails}" var="role" varStatus="position">
			<mba:choose>
				<mba:when test='${position.last}'>
				{
									<mba:choose>
				<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
					"userId":"<mba:out value="${role.userId}"/>",
				</mba:when>
				 <mba:otherwise>
				 	"userId":"<mba:out value="${role.userId}-${role.roleDesc}"/>",
				 	"userRoleDesc":"<mba:out value="${role.roleDesc}"/>",
				 </mba:otherwise>
			</mba:choose>

				  	"userIdValue":"<mba:out value="${role.userId}"/>"

				}
				</mba:when>
				<mba:otherwise>
				{
							<mba:choose>
				<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
					"userId":"<mba:out value="${role.userId}"/>",
				</mba:when>
				 <mba:otherwise>
				 	"userId":"<mba:out value="${role.userId}-${role.roleDesc}"/>",
				 	"userRoleDesc":"<mba:out value="${role.roleDesc}"/>",
				 </mba:otherwise>
			</mba:choose>

				  	"userIdValue":"<mba:out value="${role.userId}"/>"
				},
				</mba:otherwise>				
				</mba:choose>
			</mba:forEach>
			]
				},
				</mba:otherwise>				
				</mba:choose>
	
			
			</mba:forEach>
			],
							
				
				
			</mba:when>
								
				</mba:choose>

				
				
					
				"auth":"<mba:authorization />",	
				<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	
				"mbTxnType":"<mba:out name="MB_TXN_TYPE" object="cache" />",
		

				"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	
				"mbParam": "<mba:mbparam />"
}