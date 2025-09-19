<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
<mba:if test="${NORULES eq 'N'}">
	"ruleAuthority":[{
					"rules":[
				<mba:forEach items="${WFRULE}" var="rule" varStatus="position">
						{
							"ruleId":"<mba:out value="${rule.ruleId}"/>",							
							"ruleValue":"<mba:out value="${rule.ruleAuthority}"/>",
							"noOfApprovers":"<mba:out value="${rule.noOfApprovers}"/>",
							"followHierarchy":"<mba:out value="${rule.followHierarchyFlag}"/>"
						}${!position.last ? ',' : ''}										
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
</mba:if>			

	                          

	
						<mba:cget var="accIndex" name="FromAccountNumber"/>
	           <mba:cget var="OprAccountVO" name="VO_OPR_AC_LIST"/>
	          <mba:set var="selectedDebitAccountList" value="${OprAccountVO[accIndex]}"/>
	          "selectedDebitAccount":"<mba:out value="${ selectedDebitAccountList.accountNumber}"/>",
							
						
						
						
						
							 

 <mba:cget var="FREQ_TYPE_INDEX" name="frequency"/>
          
<mba:set var="FREQ_TYPE_DESC" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FRQT',FREQ_TYPE_INDEX)}" />
"paymentTypeDesc":"${FREQ_TYPE_DESC}",

<mba:cget var="FREQ_TYPE_INDEX" name="PaymentType"/>
          
<mba:set var="PAY_TYPE_DESC" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CBKP',FREQ_TYPE_INDEX)}" />
"paymentTypeDesc":"${Pay_TYPE_DESC}",




 




"confirmPageData" : [
					     "ID_FROM_NUMBER:<mba:out value="${ selectedDebitAccountList.accountNumber}"/>",
					     "ID_ADHOC_NAME:<mba:out name="AdhocPayeeFullName" object="cache" />",
						 "ID_ADHOC_NICK_NAME:<mba:out name="AdhocPayeeNickName" object="cache" />",
						 "ID_BENF_BANK_NAME:<mba:out name="BeneficiaryBankName" object="cache" />",
					     "ID_TO_ACCOUNT_NUM:<mba:out name="ToAccountNumber" object="cache" />",
						 "ID_PAYMENT_TYPE:${Pay_TYPE_DESC}",
						 
						 "ID_CDS_NUM:<mba:out name="CDSNumber" object="cache" />",
						 "ID_ISSUE_NUM:<mba:out name="IssueNumber" object="cache" />",
						 "ID_REF_NUM:<mba:out name="referenceNumber" object="cache" />",
					     
					      
				         "ID_AMOUNT:<mba:out name="amount" object="cache" />",
				         "ID_CURRENCY:<mba:out name="currency" object="cache" />",
			        	 "ID_DATE:<mba:out name="TransactionDate" object="cache" />",
			       	
			        	
						"ID_FRE_TYPE:${FREQ_TYPE_DESC}",
			        	<mba:if test="${ FREQ_TYPE_DESC eq 'Recurring'}">
			        	"ID_INSTALLMENTS:<mba:out name="Installments" object="cache" />",
			        	
						</mba:if> 
			    	   
			        	 "ID_REMARKS:<mba:out name="Remarks" object="cache" />"
						
					],  


	
"auth":"<mba:authorization/>",
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
"mbParam":"<mba:mbparam />"
}
