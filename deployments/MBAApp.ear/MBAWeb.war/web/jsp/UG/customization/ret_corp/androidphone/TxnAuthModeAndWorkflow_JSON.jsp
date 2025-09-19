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

	                         "FROM_NUMBER":"<mba:out name="DEBIT_ACCOUNT" object="cache" />",
					         "TO_NUMBER":"<mba:out name="CREDIT_ACCOUNT" object="cache" />",
					         "AMOUNT":"<mba:out name="ENTRY_AMT" object="cache" />",
					         "CURRENCY":"<mba:out name="TXN_CRN" object="cache" />",
				        	 "REMARKS":"<mba:out name="REMARKS" object="cache" />",
				        	 "SCHEDULED_TRANSFER":"<mba:out name="SCH_TRANSFER" object="cache" />",
				        	 "DATE":"<mba:out name="TXN_DATE" object="cache" />",
				        	 "NUMBER_OF_DAYS":"<mba:out name="REC_NDAYS" object="cache" />",
				        	 "CHARGE_ACCOUNT":"<mba:out name="CHARGE_ACCOUNT" object="cache" />",
				        	 "EXPECTED_CREDIT_AMOUNT":"<mba:out name="MOB_NO" object="cache" />",


	 <c:if test="${not empty DEBIT_ACCOUNT}">
						<mba:cget var="accIndex" name="DEBIT_ACCOUNT"/>
	           <mba:cget var="OprAccountVO" name="ValueObject1"/>
	          <mba:set var="selectedDebitAccountList" value="${OprAccountVO[accIndex]}"/>
	          "selectedDebitAccount":"<mba:out value="${ selectedDebitAccountList.accountNumber}"/>",
							</c:if> 
						
						
						
						
							 <c:if test="${not empty CREDIT_ACCOUNT && TXN_TYPE eq 'OWN'}">
						<mba:cget var="accIndex" name="CREDIT_ACCOUNT"/>
	           <mba:cget var="OprAccountVO1" name="FILTERCCACCOUNTS"/>
	          <mba:set var="selectedCreditAccountList" value="${OprAccountVO1[accIndex]}"/>
	          "selectedCreditAccount":"<mba:out value="${ selectedCreditAccountList.accountNumber}"/>",
							</c:if> 


 <c:if test="${TXN_TYPE eq 'XFR' || TXN_TYPE eq 'TIP' || TXN_TYPE eq 'EFP'|| TXN_TYPE eq 'EFA' || TXN_TYPE eq 'PSP'|| TXN_TYPE eq 'PSA' ||  TXN_TYPE eq 'TIA' ||TXN_TYPE eq 'RMP' }">
  		<c:if test="${not empty CREDIT_ACCOUNT}">	
				<mba:cget var="accIndex" name="CREDIT_ACCOUNT"/>
	           <mba:cget var="OprAccountVO3" name="ValueObject2"/>
	          <mba:set var="selectedCreditAccountList" value="${OprAccountVO3[accIndex]}"/>
	          "selectedCreditAccount":"<mba:out value="${ selectedCreditAccountList.beneficiaryAccountNumber}"/>",
	    </c:if>         
	         	<c:if test="${empty CREDIT_ACCOUNT}">	
	            "selectedCreditAccount":"<mba:out name="ADHOC_ACCOUNT_NUMBER" object="cache" />",
			    </c:if>  
</c:if> 

           <c:if test="${TXN_TYPE eq 'CCP'}">
		  		<c:if test="${not empty CREDIT_ACCOUNT}">
		  		        <mba:cget var="ccIndex" name="CREDIT_ACCOUNT"/>
			            <mba:cget var="CreditCardVO" name="CREDIT_ACCOUNT_VO"/>
			            <mba:set var="selectedCreditCardList" value="${CreditCardVO[ccIndex]}"/>
			          	
		  		</c:if>
		  	</c:if>





 <mba:cget var="FREQ_TYPE_INDEX" name="FREQ_TYPE"/>
          
<mba:set var="FREQ_TYPE_DESC" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FRQT',FREQ_TYPE_INDEX)}" />
"paymentTypeDesc":"${FREQ_TYPE_DESC}",




 <mba:cget var="REC_FREQ_INDEX" name="REC_FREQ"/>
          
<mba:set var="REC_FREQ_DESC" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'PMFR',REC_FREQ_INDEX)}" />
"recurringTypeFreqDesc":"${REC_FREQ_DESC}",




"confirmPageData" : [
                         <mba:set var="FROM_ACCOUNT_NUMBER" value="${ selectedDebitAccountList.accountNumber}" />
                         <c:if test="${TXN_TYPE eq 'OWN'}">					         
					         "ID_TXN_TYPE:Own Accounts",
					         "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER}",
					         "ID_TO_ACCOUNT_NUMBER:<mba:out value="${ selectedCreditAccountList.accountNumber}"/>",
					      </c:if> 
					      
					      <c:if test="${TXN_TYPE eq 'CCP'}">					         
					         "ID_TXN_TYPE:Credit Card Payment",
					         "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER} - ${ selectedDebitAccountList.accountName}",
					         "ID_TO_ACCOUNT_NUMBER:<mba:out name="CREDIT_ACCOUNT" object="cache" /> - <mba:out name="CCP_CARD_HOLDER" object="cache" />",
					      </c:if> 
					    
					     
					      
					      <c:if test="${TXN_TYPE eq 'XFR'}">					     
						      "ID_TXN_TYPE:Within Accounts",
						      "From Account Name:<mba:out value="${ selectedDebitAccountList.accountName}"/>",					       
						      "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER}",					      
						      "Beneficiary Name:<mba:out value="${ selectedCreditAccountList.beneficiaryNickName}"/>",
						      "ID_TO_ACCOUNT_NUMBER:<mba:out value="${ selectedCreditAccountList.beneficiaryAccountNumber}"/>",
					      </c:if> 
					      
					      <c:if test="${TXN_TYPE eq 'TPA'}">
					          "ID_TXN_TYPE:Within Accounts",
					          "From Account Name:<mba:out value="${ selectedDebitAccountList.accountName}"/>",
					          "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER}",	
					          "Beneficiary Name:<mba:out name="ADHOC_NAME" object="cache"/>",
						      "ID_TO_ACCOUNT_NUMBER:<mba:out name="ADHOC_ACCOUNT_NUMBER" object="cache"/>",
					      </c:if> 
					      
					      <c:if test="${TXN_TYPE eq 'TIP'}">
					       "ID_TXN_TYPE:Local Payments - RTGS",
					       "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER} - ${ selectedDebitAccountList.accountName}",
					       "ID_TO_ACCOUNT_NUMBER:<mba:out value="${ selectedCreditAccountList.beneficiaryAccountNumber}- ${ selectedCreditAccountList.beneficiaryNickName}"/>",
					      </c:if> 
					      
					      <c:if test="${TXN_TYPE eq 'TIA'}">
					       "ID_TXN_TYPE:Local Payments - RTGS",
					       "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER}",
					       "ID_TO_ACCOUNT_NUMBER:<mba:out name="ADHOC_ACCOUNT_NUMBER" object="cache" />",
					      </c:if> 
					      
					      <c:if test="${TXN_TYPE eq 'EFP'}">
					       "ID_TXN_TYPE:Local Payments - EFT",					       
					       "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER} - ${ selectedDebitAccountList.accountName}",					      
					       "ID_TO_ACCOUNT_NUMBER:<mba:out value="${ selectedCreditAccountList.beneficiaryAccountNumber} - ${ selectedCreditAccountList.beneficiaryNickName}"/>",
					      </c:if> 				      
					     
					      
					       <c:if test="${TXN_TYPE eq 'EFA'}">
					        "ID_TXN_TYPE:Local Payments - EFT",
					        "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER}",
					        "ID_TO_ACCOUNT_NUMBER:<mba:out name="ADHOC_ACCOUNT_NUMBER" object="cache" />",
					      </c:if> 
					      
					       <c:if test="${TXN_TYPE eq 'PSP'}">
					       "ID_TXN_TYPE:Local Payments - Pesalink",
					       "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER} - ${ selectedDebitAccountList.accountName}",
					       "ID_TO_ACCOUNT_NUMBER:<mba:out value="${ selectedCreditAccountList.beneficiaryAccountNumber} - ${ selectedCreditAccountList.beneficiaryNickName}"/>",
					      </c:if> 
					      
					      <c:if test="${TXN_TYPE eq 'PSA'}">
					        "ID_TXN_TYPE:Local Payments - Pesalink",
					        "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER}",
					        "ID_TO_ACCOUNT_NUMBER:<mba:out name="ADHOC_ACCOUNT_NUMBER" object="cache" />",
					      </c:if> 
					      
					       <c:if test="${TXN_TYPE eq 'RMP'}">
					        "ID_TXN_TYPE:International Payment",
					        "ID_FROM_NUMBER:${FROM_ACCOUNT_NUMBER}",
					        "ID_TO_ACCOUNT_NUMBER:<mba:out value="${ selectedCreditAccountList.beneficiaryAccountNumber}"/>",
					       </c:if>	
					      
						  <c:if test="${FREQ eq 'R'}">
						   "ID_REC_FREQ:${REC_FREQ_DESC}",
						  </c:if>	
						  				      
				         "ID_AMOUNT:<mba:out name="TXN_CRN" object="cache" /> <mba:out name="ENTRY_AMT" object="cache" />",			        	 
			        	 "ID_DATE:<mba:out name="TXN_DATE" object="cache" />",	       	 
			       	
			        	<mba:if test="${SCH_TRANSFER eq 'true'}">
						   "ID_PAYMENT_TYPE:${FREQ_TYPE_DESC}",
				        	<mba:if test="${ FREQ_TYPE_DESC eq 'Recurring'}">
					        	"ID_INSTALLMENTS:<mba:out name="REC_INSTLMNT" object="cache" />",
					        	<mba:if test="${ REC_FREQ_DESC eq 'Every N Days'}">
					        	"ID_FREQUENCY:${REC_FREQ_DESC}",
					        	"ID_NUMBER_OF_DAYS:<mba:out name="REC_NDAYS" object="cache" />",					        	
								</mba:if> 
								"ID_FREQUENCY:${REC_FREQ_DESC}",
							</mba:if> 
			    	   </mba:if> 
			    	   "ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache" />",
			    	   <mba:if  test="${FLAG  eq 'true'}">
						  "ID_EXCHANGERATE:<mba:out name="EXCHANGE_RATE" object="cache" />",
						  "ID_CONVERTED_AMOUNT:<mba:out name="convrtedValue" object="cache" />", 
						 </mba:if>
						 "ID_REMARKS:<mba:out name="REMARKS" object="cache" />"
					],  


	
"auth":"<mba:authorization/>",
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
"mbParam":"<mba:mbparam />"
}
