<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

	"accountNumber":"<mba:out name="ACCOUNTID" object="cache"  entity="ACCOUNTID"/>",
	
	<mba:set var="accountDetails" value="${ValueObject1[account_input2]}"/>
    
    "accountNickname":"${accountDetails.accountNickName}",
	
	"debitCardNumber":"<mba:out value="${ValueObject3[card_number_input] }"  entity="DEBITCARDNO"/>",
	"nameOnCard":"${ValueObject4[card_number_input].CARDNAME}",
    "status":"${ValueObject4[card_number_input].CARDSTATUS}",
     "reason":"${RBAD[reason_input].description }",
	 "auth":"<mba:authorization/>",
	 <jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	"requestMode":"${REQUEST_MODE_FLAG}",
	<mba:choose>
		<mba:when test="${NORULES eq 'N'}">
			"wfRule":[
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
			],
		
	"selectRule":"<mba:set var="selectedRule"
					value="${WFRULE[WFRULEINDEX]}"></mba:set>",
	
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
			
	"ID_ACCOUNT_NUM:<mba:out name="ACCOUNTID" object="cache"  entity="ACCOUNTID"/>",
	"ID_DEBITCARD:<mba:out value="${debitcardlist[card_number_input] }"  entity="CARDNUMBER_ARRAY"/>",
	"ID_NAME_ON_CARD:${debitcardlistdetails[card_number_input].CARDNAMEARRAY}",
    "ID_STATUS:${debitcardlistdetails[card_number_input].CARDSTATUSARRAY}",
     "ID_REASON:<mba:out name="reason_input" object="cache"/>",
    
	

           
	    
	    
					],
	
	
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}