<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="billerName" value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_NAME']}"/>
<c:set var="billersIndex"  value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_INDEX']}"/>
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<c:set var="delim" value="#" scope="request"></c:set>
{
"billerName":"${fn:split(billerName,delim)[0]}",
						
"billerTypeDesc":"<mba:out name="BillerTypeDesc" object="cache" />",

"billerNickName":"<mba:out name="BILLER_NICK_NAME" object="cache" />",

"subscriptionDate":"<mba:transactionDate tagName="TXN_DATE"/>",
"field":[
<c:set var="selectedBiller" value="${ValueObject5[billersIndex]}" ></c:set>	
	<c:set var ="fields" value="${fn:split(payeeFormat,':t')}" />
	<c:if test="${fn:length(fn:trim(payeeFormat))>0}" > 
		<c:forEach items="${fields}" var="field" varStatus="i">
		<mba:choose>
			<mba:when test='${i.last}'>
			{
			"field":"${fn:trim(fn:split(field,'|')[0])}",
			<mba:set var="billlbl" value="${fn:trim(fn:split(field,'|')[0])}" />			
				<c:set value="ConsumerCodes${i.index}" var="fieldName"></c:set>
					"index":"${i.index}",
					
				"fieldName":"${param[fieldName]}"
				<mba:set var="billnumber" value="${param[fieldName]}" />									
						
}
						</mba:when>
				<mba:otherwise>
	{
			"field":"${fn:trim(fn:split(field,'|')[0])}",
						
				<c:set value="ConsumerCodes${i.index}" var="fieldName"></c:set>
					"index":"${i.index}",
					
				"fieldName":"${param[fieldName]}"									
						
},
</mba:otherwise>
</mba:choose>
		</c:forEach>
	</c:if>
],
	
	"autoPayRequired":"<mba:out name="AutoPayRequired" object="cache" />",


	<mba:set var="autoPay" value="Yes"></mba:set>
	<mba:set var="autoPayRq" value="${cm.cache['AutoPayRequired']}"></mba:set>
	<mba:choose>
	<mba:when test="${autoPayRq eq autoPay}">
		

	"autoPayMode":"<mba:out name="AutoPayMode" object="cache" />",

	
	<mba:set var="autoPayMode" value="Limit Amount"></mba:set>
	<mba:set var="autoPayM" value="${cm.cache['AutoPayMode']}"></mba:set>
	<mba:choose>
	<mba:when test="${autoPayM eq autoPayMode}">


		"billerLimitAmount":"<mba:out name="BILLER_LIMIT_AMOUNT" object="cache" />",
	
	</mba:when>
	</mba:choose>

"debitAccount":"<mba:out name="DebitAccount" object="cache" entity="ACCOUNTID"/>",

</mba:when>
</mba:choose>



		"billerType":"${fn:split(billerName,delim)[2] }",
	

		"billerID":"${fn:split(billerName,delim)[1] }",
		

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
        <c:set var = "billerName" value = "${fn:split(billerName,delim)[0]}"/>
        <c:set var = "billerName1" value = "${fn:replace(billerName, '%20', ' ')}" />
	    "confirmPageData" : [
	      "Biller Name:${billerName1}",
	      "Nickname:<mba:out name="BILLER_NICK_NAME" object="cache" />",
	      "${billlbl}:${ConsumerCode0}"    
	    ],
		
		
		"auth":"<mba:authorization/>",
		
		<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}

