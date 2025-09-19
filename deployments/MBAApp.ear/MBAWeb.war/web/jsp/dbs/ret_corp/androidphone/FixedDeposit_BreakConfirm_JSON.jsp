<%@ include file="CommonInclude.jsp" %>
    {
    
         "depositAccount":"<mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/>",
	    "amount":"<mba:out name="AMOUNT" object="cache" />",
	    "date":"<mba:out name="DATE" object="cache" />",
	     "transferType":"<mba:out name="TRANSFER_TYPE" object="cache" />",
	     "accountNickName": "<mba:out value="${ACCOUNT_NICKNAME}"/>",  
		     
	    <c:set var="Transfermode"  value="${requestScope['UI_CACHE_MANAGER'].cache['TRANSFERTYPE']}" />
	     
	     
	    <c:if test="${Transfermode=='account'}">
     	"INITOR_ID":"<mba:out name="INITOR_ID" object="cache" entity="ACCOUNTID"/>",
     	 "accountNickName": "<mba:out value="${ACCOUNT_NICKNAME_INITOR}"/>",     	 
     	</c:if>
     	
	    "auth":"<mba:authorization/>",
	    <jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	 
	    <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_ONLINE']}" />
    	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_OFFLINE']}" />
	       
	  	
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
						
        "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	    "mbParam":"<mba:mbparam/>"
	}