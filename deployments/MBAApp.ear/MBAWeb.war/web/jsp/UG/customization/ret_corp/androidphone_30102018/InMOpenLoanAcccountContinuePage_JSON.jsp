<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{	
    <mba:cget var="selRqTp" name="selreqType"/>
	<mba:set var="selReqTp" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'TOR',selRqTp)}" />
	
	<mba:cget var="selTyFac" name="seltypeOfFacility"/>
	<mba:set var="selTypeFac" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'TOF',selTyFac)}" />
	
	<mba:cget var="selRpaySrc" name="selrepaymentSrc"/>
	<mba:set var="selRpaymntSrc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'RPS',selRpaySrc)}" />
	
	<mba:cget var="selSecofrd" name="selsecurityOffered"/>
	<mba:set var="selSecurityofrd" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'SEO',selSecofrd)}" />
	
	<mba:cget var="selamntPymntMode" name="selamntPaymentMode"/>
	<mba:set var="selPaymentMode" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'PRP',selamntPymntMode)}" />
	
	"selreqType":"${selReqTp}",
    "seltypeOfFacility":"${selTypeFac}",
    "currency": "<mba:out name="olacurrency" object="cache"/>",
    "loanAmount": "<mba:out name="olaloanAmount" object="cache"/>",                
    "selpurposeFacility":"<mba:out name="selpurposeFacility" object="cache"/>",
    "selperiodFacility":"<mba:out name="selperiodFacility" object="cache"/>",
    "selrepaymentSrc":"${selRpaymntSrc}",
    "selsecurityOffered":"${selSecurityofrd}",
    "selCIFId":"<mba:out name="selCIFId" object="cache"/>",
    "selCIFName":"<mba:out name="selCIFName" object="cache"/>",
    "selamntPaymentMode":"${selPaymentMode}",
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
					    "Request_Type:${selReqTp}",
					    "Type Of_Facility:${selTypeFac}",					   
					    "Loan_Amount": "<mba:out name="olaloanAmount" object="cache"/>",                
					    "Purpose of_Facility:<mba:out name="selpurposeFacility" object="cache"/>",
					    "Period of_Facility:<mba:out name="selperiodFacility" object="cache"/>",
					    "Repayment_Sources:${selRpaymntSrc}",
					    "Security_Offered:${selSecurityofrd}",
					    "Co-Applicant_CIFID:<mba:out name="selCIFId" object="cache"/>",
					    "Co-Applicant_CIFName:<mba:out name="selCIFName" object="cache"/>",
					    "Principal_Payment_Mode:${selPaymentMode}"	
					],
					"auth":"<mba:authorization/>",					
					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					"mbParam":"<mba:mbparam/>"
}