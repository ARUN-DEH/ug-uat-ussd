<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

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
				
				"ID_FROM_ACCOUNT":"<mba:out name="DEBIT_ACCOUNT" object="cache" />",
				"TO_NUMBER":"<mba:out name="CREDIT_ACCOUNT" object="cache" />",
				
				"confirmPageData" : [
				   <c:if test="${TXN_TYPE eq 'IBP'}">
				       <mba:cget var="accIndex" name="CREDIT_ACCOUNT"/>
	                   <mba:cget var="OprAccountVO2" name="ValueObject2"/>
	                   <mba:set var="selectedCreditAccountList" value="${OprAccountVO2[accIndex]}"/>
	                   
	                   <c:if test="${not empty DEBIT_ACCOUNT}">
						<mba:cget var="accIndex" name="DEBIT_ACCOUNT"/>
				           <mba:cget var="OprAccountVO" name="ValueObject1"/>
				           <mba:set var="selectedDebitAccountList" value="${OprAccountVO[accIndex]}"/>				          
						</c:if> 
	                   
					   "ID_TXN_TYPE:<mba:out value="${ selectedCreditAccountList.billerName}"/>",
	                   "ID_FROM_NUMBER:<mba:out value="${ selectedDebitAccountList.accountNumber}"/>",
	                   "ID_BILLER:<mba:out value="${ selectedCreditAccountList.billerNickName}"/>",
	                   "ID_CONSUMER_CODE:<mba:out name="SELECTED_CONSUMERCODE" object="cache"/>",				       
	                   "ID_AMOUNT:<mba:out name="TXN_CRN" object="cache" /> <mba:out name="ENTRY_AMT" object="cache" />",
	                   
					  <%--  "ID_REMARKS:<mba:out name="REMARKS" object="cache" />",	  --%>   
					   	<mba:set var="remarks"  value="${requestScope['UI_CACHE_MANAGER'].cache['REMARKS']}" />
					 	"ID_REMARKS: <mba:out value="${cfn:replace(REMARKS,'&amp;','&')}"/>",
	                   "ID_DATE:<mba:out name="TXN_DATE_day" object="cache" />/<mba:out name="TXN_DATE_month" object="cache" />/<mba:out name="TXN_DATE_year" object="cache" />",
					   "ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>",
					   	
					   <mba:if  test="${FLAG  eq 'true'}">
						  "ID_EXCHANGERATE:<mba:out name="EXCHANGE_RATE" object="cache" />", 
						  
						   "ID_CONVERTED_AMOUNT:<mba:out name="convrtedValue" object="cache" />",
						 </mba:if>	
						 
					</c:if>	
					], 
				
"auth" : "<mba:authorization />",	
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}