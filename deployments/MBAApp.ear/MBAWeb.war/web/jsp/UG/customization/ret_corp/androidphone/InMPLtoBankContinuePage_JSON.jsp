<%@ include file="CommonInclude.jsp" %>
{              
                                
                "confirmPageData" : [
                       <mba:cget var="accIndex" name="FROM_ACCOUNT_ID"/>
                            <mba:cget var="OpeAccountVO" name="ValueObject1"/>
                        <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                            "ID_FROM_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber} - ${ selectedAccountList.accountName}"/>",
                            <mba:if test="${IS_ADHOC_FLOW eq false}">
							<mba:cget var="toAccIndex" name="TO_ACCOUNT_ID"/>
                       <mba:cget var="BenfVO" name="ValueObject2"/>
                            <mba:set var="selectedBenfList" value="${BenfVO[toAccIndex]}"/>                                                        
					         "ID_TO_ACCOUNT_NUMBER:<mba:out value="${ selectedBenfList.beneficiaryAccountNumber} - ${ selectedBenfList.beneficiaryNickName}"/>",
                        </mba:if>
                        <mba:if test="${IS_ADHOC_FLOW eq true}">
                          "ID_TO_ACCOUNT:<mba:out value="${ADHOC_ACCOUNT_NUMBER}"/>",
                           "Beneficiary Name:<mba:out name="ADHOC_NAME" object="cache"/>",
                        </mba:if>
                       
                          "ID_AMOUNT:<mba:out name="TOTAL_TXN_AMT" object="cache"/>",
                           
                                                                                
                		<mba:if test="${UserType eq '2'}">
                        	<mba:cget var="accIndex" name="CHARGE_ACCOUNT_ARRAY_ID"/>
                            <mba:cget var="OpeAccountVO" name="ValueObject1"/>
                        	<mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                       		"ID_CHRG_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",
                       </mba:if>
                        "ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>",
                        "ID_CURRENCY:<mba:out name="TXN_CRN" object="cache"/>",
                        "ID_DATE:<mba:out name="TXN_DATE" object="cache"/>",
                        "ID_NARRATION:<mba:out name="ENT_REMARKS" object="cache"/>"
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
                                "auth":"<mba:authorization/>",
                                "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
                                "mbParam":"<mba:mbparam/>"
}