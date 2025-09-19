<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>

{				
	"processDate":"<mba:out name="PROCESS_DATE" object="cache" />",
	"amount":"<mba:out name="USERENTEREDAMOUNT" object="cache" />",
	"currency":"<mba:out name="USERCHOSENCURRENCYDESC" object="cache" />",
	
	
	
	
		 
	<mba:set var="acct" value="${cm.cache['USERCHOSENACCID']}"/>
					"accountNumber":"<mba:out value="${acct}" entity="ACCOUNTID"/>",
	 
	"userName":"<mba:out name="USERNAME" object="cache" />",
	"userAddress":"<mba:out name="ADDRESS" object="cache" />",
	"city":"<mba:out name="CITY" object="cache" />",
	"pincode":"<mba:out name="PINCODE" object="cache" />",
	"country":"<mba:out name="COUNTRYNAME" object="cache" />",
	
	
	
	<mba:cget var="accIndex" name="USERCHOSENACCID"/>
           <mba:cget var="OprAccountVO" name="ValueObject1"/>
          <mba:set var="selectedAccountList" value="${OprAccountVO[accIndex]}"/>
          "selectedAccount":"<mba:out value="${ selectedAccountList.accountNumber}"/>",
          
          
          <mba:cget var="proTypeIndex" name="Producttype"/>
          
<mba:set var="proTypeDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'PTR',proTypeIndex)}" />
"recFreq":"${proTypeDesc}",
          
        
	
	
	
	"confirmPageData" : [
						"ID_PROCESS_DATE:<mba:out name="PROCESS_DATE" object="cache" />",
						"ID_AMOUNT:<mba:out name="USERCHOSENCURRENCYDESC" object="cache" /> <mba:out name="USERENTEREDAMOUNT" object="cache" />",
					    "ID_ACCOUNT_NUM:<mba:out value="${ selectedAccountList.accountNumber}"/>",
					   
						"ID_USER_NAME:<mba:out name="USERNAME" object="cache" />",
						"ID_TYPE_PRO:<mba:out value="${proTypeDesc}"/>"
					],  
	
	
	
	
	
	"auth":"<mba:authorization/>",
	<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

	<mba:if test="${REQUEST_MODE_FLAG eq 'F' ||REQUEST_MODE_FLAG eq 'B' }" >
		"isOnline":"false",
	</mba:if>
	<mba:if test="${REQUEST_MODE_FLAG eq 'O' }" >
		"isOnline":"true",
	</mba:if>
	<mba:if test="${REQUEST_MODE_FLAG eq 'B' }" >
		"isOnline":"true",
	</mba:if>
	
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
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}