<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"%>

{


"accountId":"<mba:out name="ACCOUNTID" object="cache" entity="ACCOUNTID"/>",
<mba:set var="accountDetails" value="${ValueObject1[account_input2]}"/>
    
 "accountNickname":"${accountDetails.accountNickName}",
"debitCardNumber":"<mba:out value="${ValueObject3[debitcard] }" entity="DEBITCARDNO"/>",
"nameOnCard":"<mba:out value="${ValueObject4[debitcard].CARDNAME }" />", 
"cardStatus":"<mba:out value="${ValueObject4[debitcard].CARDSTATUS }" />",
"reasonDescription":"<mba:out value="${RCDC[reason_input].description }"/>",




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
										
					 <mba:cget var="accIndex" name="account_input2"/>
                     <mba:cget var="OpeAccountVO" name="ValueObject1"/>
                     <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                     "ID_SEL_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",	
	                "ID_DEBITCARD:<mba:out value="${debitcardlist[debitcardnumber]}"  entity="CARDNUMBER_ARRAY"/>",
					 
					 <mba:cget var="branchIndex" name="Branch"/>
                     <mba:cget var="BranchVO" name="ValueObject7"/>
                     <mba:set var="selectedBranchList" value="${BranchVO[branchIndex]}"/>
                     "ID_BRANCH:<mba:out value="${selectedBranchList.branchName}"/>",
					 <mba:cget var="IdType" name="IdProof"/>
                     <mba:set var="IdDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'IDT',IdType)}" />
                    
					  <mba:if test="${isCollectByOthers eq 'false'}">
			              "ID_COLLECTORS_NAME:<mba:out name="Custname" object="cache"/>",			              
			              "ID_COLLECTOR_IDDEATILS:${IdDesc}/<mba:out name="IdNumber" object="cache"/>"
			           </mba:if>    
	
					
					],


"auth":"<mba:authorization />", 
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
  "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
 "mbParam":"<mba:mbparam/>"	
 
 }