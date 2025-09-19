<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{

<mba:set var="account" value="${ValueObject8}"></mba:set>




					"fromAccountNumber":"<mba:out value="${account.accountNumber}" entity="ACCOUNTID"/>",
					

<mba:set var="beneficiary" value="${ValueObject9}"></mba:set>
	
					"toAccountNumber":"<mba:out value="${beneficiary.beneficiaryNickName}"/>",
					
			
					"enteredAmt":"<mba:out name="ENTRY_AMT" object="cache"/>",
					
					"txnCurrency":"<mba:out name="TXN_CRN" object="cache"/>",
					
					"exchangeRate":"<mba:out name="EXCHANGE_RATE" object="cache"/>",
					
					<mba:cget var="freqType" name="REC_FREQ"/>
        			<mba:set var="freqDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'MDMF',freqType)}" />
            		"recFreq":"${freqDesc}",

					"recNdays":"<mba:out name="REC_NDAYS" object="cache"/>",
					
					"txnDate":"<mba:out name="TXN_DATE_DISPLAY" object="cache"/>",

					"holCrit":"<mba:out name="HOL_CRIT_DISPLAY" object="cache"/>",
					
					"recNoInstall":"<mba:out name="REC_INSTLMNT" object="cache"/>",
					
					"remark":"<mba:out name="REMARKS" object="cache"/>",
					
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
				
				"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	
				"mbParam": "<mba:mbparam />"
				}