<%@ include file="CommonInclude.jsp" %>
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
	
     "Amount":"<mba:out name="ENTRY_AMT" object="cache"/>",
   "Debit Account":"<mba:out name="DEBIT_ACCOUNT" object="cache"/>",
   "Frequency Type":"<mba:out name="FREQ_TYPE" object="cache"/>",
   "Currency":"<mba:out name="TXN_CRN" object="cache"/>",
   "Remarks":"<mba:out name="REMARKS" object="cache"/>",
   



 <c:if test="${not empty DEBIT_ACCOUNT}">
						<mba:cget var="accIndex" name="DEBIT_ACCOUNT"/>
	           <mba:cget var="OprAccountVO" name="ACCOUNTS"/>
	          <mba:set var="selectedDebitAccountList" value="${OprAccountVO[accIndex]}"/>
	          "selectedDebitAccount":"<mba:out value="${ selectedDebitAccountList.accountNumber}"/>",
							</c:if> 
							
							
							
			 <c:if test="${not empty BEN_ACCNT_NUMBER}">				
						<mba:cget var="accIndex" name="BEN_ACCNT_NUMBER"/>
	           <mba:cget var="OprAccountVO3" name="ValueObject2"/>
	          <mba:set var="selectedCreditAccountList" value="${OprAccountVO3[accIndex]}"/>
	          "selectedCreditAccount":"<mba:out value="${ selectedCreditAccountList.beneficiaryAccountNumber}"/>",
				</c:if> 
				
							


	"confirmPageData" : [
	               
	               <mba:if test="${AGGRE_ID eq 'MP'}">
	                 "ID_SERVICE_PROVIDER:M-Pesa",
	              </mba:if>
	              <mba:if test="${AGGRE_ID eq 'AM'}">
	                 "ID_SERVICE_PROVIDER:Airtel Money",
	              </mba:if>
					<mba:choose>
						<mba:when test="${not empty BEN_ACCNT_NUMBER && IS_ADHOC_FLOW eq 'false'}">
							<mba:cget var="accIndex" name="BEN_ACCNT_NUMBER"/>
							<mba:cget var="OprAccountVO3" name="ValueObject2"/>
							<mba:set var="selectedCreditAccountList" value="${OprAccountVO3[accIndex]}"/>
							"ID_MOB_NO:<mba:out value="${ selectedCreditAccountList.beneficiaryAccountNumber}"/>",
						</mba:when>
						<mba:otherwise>
							<c:if test="${IS_ADHOC_FLOW eq 'true'}">
							"ID_MOB_NO:<mba:out name="ADHOC_ACCOUNT_NUMBER" object="cache"/>",			  
							</c:if>
						</mba:otherwise>
					</mba:choose>
			  
	                       <mba:cget var="accIndex" name="DEBIT_ACCOUNT"/>
                            <mba:cget var="OpeAccountVO" name="ACCOUNTS"/>
                        <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                         "ID_DBT_ACNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",	                         
    	                 "ID_BILL_AMOUNT:<mba:out name="TXN_CRN" object="cache"/> <mba:out name="ENTRY_AMT" object="cache"/>",
                         "ID_NARRATION:<mba:out name="REMARKS" object="cache"/>",
                         "ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>",     
                                              
                          <c:if test="${not empty REC_INSTLMNT}">
                          "ID_INSTALLMENTS:<mba:out name="REC_INSTLMNT" object="cache"/>",
                          
 							<mba:cget var="REC_FREQ_INDEX" name="REC_FREQ"/>
          
							<mba:set var="REC_FREQ_DESC" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'PMFR',REC_FREQ_INDEX)}" />
							"ID_REC_FREQ:${REC_FREQ_DESC}",
							
							<mba:if test="${ REC_FREQ_DESC eq 'Every N Days'}">
					        
					        	"ID_NUMBER_OF_DAYS:<mba:out name="REC_NDAYS" object="cache" />",					        	
								</mba:if> 
						
							
							</c:if> 
							
						
	          
	          <mba:cget var="FREQ_TYPE_INDEX" name="FREQ_TYPE"/>
          
                  <mba:set var="FREQ_TYPE_DESC" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FRQT',FREQ_TYPE_INDEX)}" />
				  <mba:if test="${not empty FREQ_TYPE_DESC}">
                   "ID_FREQUENCY:${FREQ_TYPE_DESC}",
                  </mba:if>
	
	          <mba:if test="${UserType eq '2'}">
                        	<mba:cget var="accIndex" name="CHARGE_ACCOUNT_ARRAY_ID"/>
                            <mba:cget var="OpeAccountVO" name="ACCOUNTS"/>
                        	<mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                       		"ID_CHRG_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",
                       </mba:if>
		       
		  
	         
	          
	                  
					], 
		
		
		"auth":"<mba:authorization />",
		<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}