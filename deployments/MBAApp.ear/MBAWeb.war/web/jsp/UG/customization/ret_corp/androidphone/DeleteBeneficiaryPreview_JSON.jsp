<%@ include file="CommonInclude.jsp" %>
{

	
	<mba:set var="benfDetail" value="${ValueObject3}"/>	
				
									"beneficiaryName":"<mba:out name="NAME_BNF" object="cache" />",							
									
									"beneficiaryNickName":"<mba:out name="BNF_NICK_NAME" object="cache" />",							
									
									"beneficiaryEntityType":"<mba:out name="BNF_ENTITY_TYPE" object="cache" />",							
								
									"beneficiaryBankName":"<mba:out name="BNF_BANK_NAME" object="cache" />",
									
									"beneficiaryOtherBank":"<mba:out name="BNF_OTHERBANK_BRANCH" object="cache" />",
									
									"beneficiaryRoutingNo":"<mba:out name="BANK_IDEN" object="cache" />",
									
									"beneficiaryAccountNumber":"<mba:out value="${benfDetail.benfAccountNo}" entity="ACCOUNTID"/>",
									"needRemarks":"true",
									<mba:choose>
										<mba:when test="${benfDetail.bnfBankNetworkType ne 'null' && !benfDetail.bnfBankNetworkType eq 'WIB' }">
									
											<mba:set var="networkType" value="${benfDetail.bnfBankNetworkType}"></mba:set>
											
													<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
												<mba:choose>
														<mba:when test='${cocd.code eq BNF_ACCOUNT_TYPE}'>
															<mba:set var="accountType" value="${cocd.description}"></mba:set>
														</mba:when>
														<mba:otherwise>
															<mba:set var="accountType" value="${BNF_ACCOUNT_TYPE}"></mba:set>
														</mba:otherwise>
												</mba:choose>
										</mba:forEach>
									
										</mba:when>
										<mba:otherwise>
												<mba:set var="networkType" value=""></mba:set>
												<mba:set var="accountType" value=""></mba:set>
										</mba:otherwise>
									
									</mba:choose>
									
									"beneficiaryNetworkType":"<mba:out value="${networkType}" />",
									
									"beneficiaryAccountType":"<mba:out value="${accountType}" />",

	
	
"beneficiaryNotificationList":[
	<mba:forEach items="${ValueObject8}" var="notificationDetails" varStatus="rowCounter">
			{
					"beneficiaryNotificationChannel":"${notificationDetails.notificationChannel}",
					"beneficiaryNotificationAddress":"${notificationDetails.notificationAddress}"
			}
		${!rowCounter.last ? ',' : ''}			
	</mba:forEach>
	],
	

	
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
	     	 "selectRule":"<mba:set var="selectedRule" value="${WFRULE[WFRULEINDEX]}"></mba:set>",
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
        "Name:<mba:out name="NAME_BNF" object="cache" />",	
		"Nickname:<mba:out name="BNF_NICK_NAME" object="cache" />",			
		"Bank Name:<mba:out name="BNF_BANK_NAME" object="cache" />/<mba:out name="BNF_OTHERBANK_BRANCH" object="cache" />",									
		"Account Number:<mba:out value="${benfDetail.benfAccountNo}"/>"	
	],
	
"auth":"<mba:authorization/>",		
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"					
}