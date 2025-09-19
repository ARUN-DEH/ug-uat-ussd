<%@ include file="CommonInclude.jsp" %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<mba:set var="account" value="${cm.cache['SELECTED_ACCT']}"></mba:set>

"accountNumber":"<mba:out value="${account.accountNumber}" entity="ACCOUNTID"/>",
	
<mba:choose>
		<mba:when test="${cm.cache['ChequeNoFrom'] eq '' or cm.cache['ChequeNoFrom'] eq null}">
		
		"chequeNumber":"<mba:out name="CHEQUE_NUMBER" object="cache" />",
					
		</mba:when>
	
<mba:otherwise>
		"chequeNoForm":"<mba:out name="ChequeNoFrom" object="cache" />",
					
		"chequeNoTo":"<mba:out name="ChequeNoTo" object="cache" />",
					
</mba:otherwise>
</mba:choose>
	
"reasonCodeDisplay":"<mba:out name="REASON_CODE_DISPLAY" object="cache" />",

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