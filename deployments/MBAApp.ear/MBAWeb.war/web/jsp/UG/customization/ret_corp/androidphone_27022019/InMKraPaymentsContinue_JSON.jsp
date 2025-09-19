<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
	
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
	
		            "EslipNumber":"<mba:out name="EslipNumber" object="cache"/>",
					"TaxPayerName":"<mba:out name="TaxPayerName" object="cache"/>",
					"TaxPaymentDate":"<mba:out name="TaxPaymentDate" object="cache"/>",
					"Account":"<mba:out name="Account" object="cache"/>",
					"TaxPin":"<mba:out name="TaxPin" object="cache"/>",
					"TaxAmount":"<mba:out name="TaxAmount" object="cache"/>",
					"Remarks": "<mba:out name="Remarks" object="cache"/>",
					"PayeeId": "<mba:out name="PayeeId" object="cache"/>",
    
	
	"confirmPageData" : [
	
	                "ID_ESLIPNUMBER:<mba:out name="EslipNumber" object="cache"/>",
					"ID_TAXPAYER_NAME:<mba:out name="TaxPayerName" object="cache"/>",
					"ID_TAXPAYMENTDATE:<mba:out name="TaxPaymentDate" object="cache"/>",
					
					<mba:cget var="accIndex" name="Account"/>
                     <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                      <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                      "ID_CHARGEACCOUNT:<mba:out value="${selectedAccountList.accountNumber}"/>",
					
					
					"ID_TAXPIN:<mba:out name="TAXPAYPIN" object="cache"/>",
					"ID_AMOUNT:<mba:out name="TAXAMOUNT" object="cache"/>",
					"ID_REMARKS:<mba:out name="Remarks" object="cache"/>",
					
					<mba:if test="${UserType eq '2'}">
                        	<mba:cget var="accIndex" name="CHARGE_ACCOUNT_ARRAY_ID"/>
                            <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                        	<mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                       		"ID_CHRG_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",
                     </mba:if>
                       
	                  "ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>"
	
	
					
	
					],
	
	"auth":"<mba:authorization/>",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
 
}