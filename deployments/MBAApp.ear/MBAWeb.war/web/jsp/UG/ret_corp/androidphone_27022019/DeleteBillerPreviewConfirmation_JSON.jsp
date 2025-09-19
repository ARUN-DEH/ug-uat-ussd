<%@ include file="CommonInclude.jsp" %>	
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
{
	<mba:set value="${ValueObject8}" var="billers" ></mba:set>	
	"billerName":"<mba:out value="${billers.billerName}"/>",
	"billerNickName":"<mba:out value="${billers.billerNickName}"/>",
	"billerType":"<mba:out value="${billers.billerDesc}"/>",					 
	"billerNickName":"<mba:out value="${billers.billerNickName}"/>",					 
	"billerSubscriptionDate":"<mba:out value="${billers.subscriptionDate}"/>",	
	"billerConsumerCode":"<mba:out value="${billers.consumerCode}"/>",	
	"autoPayRequired":"<mba:out value="${billers.autoPayRequired}"/>",	
	
	<mba:set var="status" value="Yes"></mba:set>
	<mba:choose>
	<mba:when test="${billers.autoPayRequired eq status}">
		"billerPayMode":"<mba:out value="${billers.autoPayMode}"/>",
	<mba:set var="status" value="Limit Amount"></mba:set>
	<mba:choose>
	
	<mba:when test="${billers.autoPayMode eq status}">
		"billerLimitAmount":"<mba:out value="${billers.limitAmount}"/>",
	</mba:when>
	</mba:choose>
	"billerDebitAccount":"<mba:out value="${billers.debitAccount}"/>",

</mba:when>
</mba:choose>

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
	     	 "selectRule":"<mba:set var="selectedRule" value="${WFRULE[WFRULEINDEX]}"></mba:set>",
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
	
	<mba:set value="${ValueObject8}" var="billers" ></mba:set>
	
	
	
	"ID_CONSUMER_NUMBER:<mba:out value="${billers.consumerCode}"/>",
	
	"ID_ENABLE_BILL_PAY:<mba:out value="${billers.autoPayRequired}"/>",
	
	"ID_NAME:<mba:out value="${billers.billerName}"/>",
						 
	"ID_NICKNAME:<mba:out value="${billers.billerNickName}"/>"
	
	],
	
	"auth":"<mba:authorization/>",
	"needRemarks":"true",
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
}
	
