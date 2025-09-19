<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
		
					"accNo":"<mba:out name="LYPFUD_USERCHOSENACCID" object="cache" />",
				"mobileNo":"<mba:out name="mobileNumber" object="cache" />",
				"Deregister":"<mba:out name="IS_PRIM_ACCNT" object="cache" />",
				
				
	
			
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
					     	
						  
			            "Account Number:<mba:out name="LYPFUD_USERCHOSENACCID" object="cache" />",
				        "Mobile Number:<mba:out name="mobileNumber" object="cache" />",
				        "CIF ID:<mba:out name="cifId" object="cache" />",
				        <mba:if test="${IS_PRIM_ACCNT  eq 'Y'}">
				         "Primary Account:Yes"
				        </mba:if>
			        	 <mba:if test="${IS_PRIM_ACCNT  eq 'N'}">
				         "Primary Account:No"
				         </mba:if>
						
						
					],  





                        

					"auth":"<mba:authorization/>",
					<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					"mbParam":"<mba:mbparam/>"
					}