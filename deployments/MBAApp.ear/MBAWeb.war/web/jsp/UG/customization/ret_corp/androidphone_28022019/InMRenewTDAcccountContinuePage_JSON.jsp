<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{	
    
	<mba:cget var="selInstructType" name="InstructType"/>
	<mba:set var="selInstrtType" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'RNI',selInstructType)}" />
	
	
	<mba:set var="ddDays" value="${requestScope['UI_CACHE_MANAGER'].cache['depositDurationDays']}" />
	<mba:set var="ddMonth" value="${requestScope['UI_CACHE_MANAGER'].cache['depositDurationMonths']}" />
	
	
	<mba:cget var="accIndex" name="Deposit_Account"/>
    <mba:cget var="dopAccountVO" name="ValueObject2"/>
    <mba:set var="selectedAccountList" value="${dopAccountVO[accIndex]}"/>
    
    
    
	"Deposit_Account":"<mba:out value="${ selectedAccountList.accountNumber}"/>",
    "InstructType":"${selInstrtType}",
    "depositDurationMonths": "<mba:out name="depositDurationMonths" object="cache"/>",
    "depositDurationDays": "<mba:out name="depositDurationDays" object="cache"/>",
    "remarks": "<mba:out name="fdrremarks" object="cache"/>",                 
   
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
					    "ID_DEP_ACNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",
					    "ID_INST_TYPE:${selInstrtType}",
					    <mba:if test='${selInstructType eq "F"}'>
					      <mba:cget var="debitaccIndex" name="debitAccount"/>
						  <mba:cget var="oprAccountVO" name="VO_OPR_AC_LIST"/>
						  <mba:set var="seldebitAccountList" value="${oprAccountVO[debitaccIndex]}"/>
                         "Amount to renewed : <mba:out name="fixedAmount" object="cache"/>",
                         "Debit Account : ${seldebitAccountList.accountNumber}",
			            </mba:if>
						<mba:choose>
					    <mba:when test="${selInstrtType eq 'Do not Renew'}">
					    </mba:when>
					    <mba:otherwise>
					     <mba:if test='${not empty ddDays}'>
					        "ID_DEP_DURATION:${ddDays} days",
					     </mba:if>
					     <mba:if test='${ddMonth ne "0"}'>
					        "ID_DEP_DURATION:${ddMonth} Months",
					     </mba:if>
					    </mba:otherwise>
					    </mba:choose>

					    "ID_REMARKS:<mba:out name="fdrremarks" object="cache"/>",	
					],
					"auth":"<mba:authorization/>",					
					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					"mbParam":"<mba:mbparam/>"
}