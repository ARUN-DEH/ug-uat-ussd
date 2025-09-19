<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"accountNumber":"<mba:out name="ACCOUNTID" object="cache" entity="ACCOUNTID" />",
	"accountNickname":"<mba:out value="${ValueObject1[account_input2].accountNickName}" />",
	"debitCardNumber":"<mba:out	value="${ValueObject3[debitcard] }"  entity="DEBITCARDNO"/>",
	"nameOnCard":"${ValueObject4[debitcard].CARDNAME}",
    "status":"${ValueObject4[debitcard].CARDSTATUS}",
			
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
										
					 <mba:cget var="accIndex" name="AccountNumber"/>
                     <mba:cget var="OpeAccountVO" name="ValueObject1"/>
                     <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                     "ID_SEL_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",	
	                "ID_DEBITCARD:<mba:out value="${debitcardlist[debitcard]}"  entity="DEBITCARDNO"/>",
                     "ID_LIMIT_TYPE:<mba:out name="limitType" object="cache"/>",
					  <mba:if test="${limitType eq 'Temporary'}">
			              "ID_FROM_DATE:<mba:out name="Fromdate" object="cache"/>",			              
			              "ID_TO_DATE:<mba:out name="Todate" object="cache"/>"
			           </mba:if>    
	
					
					],
	"auth":"<mba:authorization/>",
	<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}