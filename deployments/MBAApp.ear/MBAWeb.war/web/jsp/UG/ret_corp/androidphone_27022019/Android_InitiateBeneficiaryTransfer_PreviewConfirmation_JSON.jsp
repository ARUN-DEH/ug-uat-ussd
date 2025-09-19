<%@ include file="CommonInclude.jsp" %>
{

	
	
<mba:set var="account" value="${ValueObject8}"></mba:set>			
		
					"accountID":"<mba:out value="${account.accountNumber}" entity="ACCOUNTID"/>",
					
	<mba:set var="beneficiary" value="${ValueObject9}"></mba:set>
	
					"beneficaryNickName":"<mba:out value="${beneficiary.beneficiaryNickName}"/>",
					
					"entryAmount":"<mba:out name="ENTRY_AMT" object="cache"/>",
					
	
	<mba:set var="exchange" value="${ValueObject6}"></mba:set>

	<mba:set var="dummyVal" value=""></mba:set>

	<mba:choose>

	<mba:when test="${exchange != dummyVal}">

					
					"exchangeRate":"<mba:out name="EXCHANGE_RATE" object="cache"/>",
					
	
	</mba:when>

</mba:choose>

			
					"txnCurrency":"<mba:out name="TXN_CRN" object="cache"/>",

					
					"networkID":"<mba:out name="NETWORK_ID" object="cache"/>",

					"txnDate":"<mba:out name="TXN_DATE_DISPLAY" object="cache"/>",

					"remarks":"<mba:out name="REMARKS" object="cache"/>",
					
	 
	 "notificationList":[
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL1}",
            "notificationAddress": "${NOTIFICATION_ADDRESS1}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL2}",
            "notificationAddress": "${NOTIFICATION_ADDRESS2}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL3}",
            "notificationAddress": "${NOTIFICATION_ADDRESS3}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL4}",
            "notificationAddress": "${NOTIFICATION_ADDRESS4}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL5}",
            "notificationAddress": "${NOTIFICATION_ADDRESS5}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL6}",
            "notificationAddress": "${NOTIFICATION_ADDRESS6}"
			}				
],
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
	
	"auth":"<mba:authorization/>",
	<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	
"mbTxnType":"<mba:out name="MB_TXN_TYPE" object="cache"/>",

"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	}
