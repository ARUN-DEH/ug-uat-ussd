<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
	
					 <mba:set var="acct" value="${cm.cache['selectedPSAccount']}"/>
					"accountNumber":"<mba:out value="${acct}" entity="ACCOUNTID"/>",				
					"selectedBranchIndex":"<mba:out name="selectedBranch" object="cache"/>",
					"fromDay":"<mba:out name="fromDay" object="cache"/>",
					"fromMonth":"<mba:out name="fromMonth" object="cache"/>",
					"fromYear":"<mba:out name="fromYear" object="cache"/>",
					"toDay":"<mba:out name="toDay" object="cache"/>",
					"toMonth":"<mba:out name="toMonth" object="cache"/>",					
					"toYear":"<mba:out name="toYear" object="cache"/>",					
					"selectedIdProof":"<mba:out name="idProof" object="cache"/>",					
					"custName":"<mba:out name="customerName" object="cache"/>",
					"idNumber":"<mba:out name="idNumber" object="cache"/>",                  
                    <mba:cget var="accIndex" name="selectedPSAccount"/>
                    <mba:cget var="OprAccountVO" name="ValueObject1"/>
                    <mba:set var="selectedAccountList" value="${OprAccountVO[accIndex]}"/>
                    "selectedAccount":"<mba:out value="${ selectedAccountList.accountNumber}"/>",
                    <mba:cget var="branchIndex" name="selectedBranch"/>
                    <mba:cget var="BranchVO" name="ValueObject7"/>
                    <mba:set var="selectedBranchList" value="${BranchVO[branchIndex]}"/>
                    "selectedBranch":"<mba:out value="${ selectedBranchList.branchName}"/>",
           
         
            <mba:cget var="idProofIndex" name="idProof"/>
          
<mba:set var="idProofDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'IDT',idProofIndex)}" />
"recFreq":"${idProofDesc}",
          
 


	
<mba:cget var="toDate" name="toDay"/>					
<mba:cget var="toMonth" name="toMonth"/>					
<mba:cget var="toYear" name="toYear"/>	

 
<mba:cget var="date" name="fromDay"/>					
<mba:cget var="month" name="fromMonth"/>					
<mba:cget var="year" name="fromYear"/>	
 
 
<mba:set var="txnDate" value="${date}${month}${year}" />	
<mba:set var="toSelectedDate" value="${toDate}${toMonth}${toYear}" />	


				
<mba:set var="existingFormat" value="ddMMyyyy" />
"txnDated":"${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],txnDate,existingFormat)}", 
			
			
					
					
	<mba:choose>
		<mba:when test="${NORULES eq 'N'}">
					
	<mba:set var="selectedRule" value="${WFRULE[0]}"></mba:set>  
	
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
					     "ID_ACCOUNT_NUM:<mba:out value="${ selectedAccountList.accountNumber}"/>",
					     "ID_BRANCH:<mba:out value="${selectedBranchList.branchName}"/>",
					      "ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>",
					     "ID_END_DATE:${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],toSelectedDate,existingFormat)}", 
						 "ID_START_DATE:${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],txnDate,existingFormat)}",
					     <mba:set var="isCollectedByOthers" value="${requestScope['UI_CACHE_MANAGER'].cache['isCollectByOthers']}" />
					      <mba:if test="${isCollectedByOthers eq 'true'}">
				              "ID_CUSTOMER_NAME:<mba:out name="customerName" object="cache"/>",
				              "ID_COLLECTOR_IDDEATILS:${idProofDesc}/<mba:out name="idNumber" object="cache"/>",				           
				           </mba:if> 
						  <mba:if test="${isCollectedByOthers eq 'false'}">
						    "ID_COLLECTED_BY:Self"
						   </mba:if> 
						   
					],  

					"auth":"<mba:authorization/>",
					<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					"mbParam":"<mba:mbparam/>"
					}