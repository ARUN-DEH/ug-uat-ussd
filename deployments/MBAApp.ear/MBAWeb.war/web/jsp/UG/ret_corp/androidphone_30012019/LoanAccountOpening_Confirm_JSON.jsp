<%@ include file="CommonInclude.jsp" %>
{

	"userEnteredAmount":"<mba:out name="USERENTEREDAMOUNT" object="cache" />",
	"userChosenCurrencyDesc":"<mba:out name="USERCHOSENCURRENCYDESC" object="cache" />",
	"userChosenCurrencyValue":"<mba:out name="USERCHOSENCURRENCYVAL" object="cache" />",
	"loanStartDate":"<mba:out name="LOAN_START_DATE" object="cache" />",	
	"disbursementModeDesc":"<mba:out name="DISBURSEMENT_MODE_DESC" object="cache" />",
	"interestRateValue":"<mba:out name="INTEREST_RATE_VALUE" object="cache" />",
	
	<c:set var="DisbMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['DISBURSEMENT_MODE']}" />
	<c:if test="${DisbMode=='Credit to Account'}"/>
	
	"userChosenAccid":"<mba:out name="USERCHOSENACCID_LOAN" object="cache" entity="ACCOUNTID" />",
	"purpose":"<mba:out name="PURPOSE" object="cache" />",
	"principalPayModeDesc":"<mba:out name="PRINCIPAL_PAY_MODE_DESC" object="cache" />",
	
	<c:set var="PrinPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['PRINCIPAL_PAY_MODE']}" />
	<c:if test="${PrinPayMode=='Debit to Account'}"/>
	
    "prinPayAcc":"<mba:out name="PRIN_PAY_ACC" object="cache" entity="ACCOUNTID" />",
    "interestPayModeDesc":"<mba:out name="INTEREST_PAY_MODE_DESC" object="cache" />",
	 
	<c:set var="IntPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['INTEREST_PAY_MODE']}" />
	<c:if test="${IntPayMode=='Debit to Account'}"/>
				
	"intPayAcc":"<mba:out name="INT_PAY_ACC" object="cache" entity="ACCOUNTID" />",
	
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

	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_OFFLINE']}" />

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"

}