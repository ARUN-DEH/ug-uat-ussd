<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<mba:set var="consumerCode"  value="${requestScope['UI_CACHE_MANAGER'].cache['CONSUMER_CODE']}" />
<mba:set var="payeeDelim" value='${fn:replace(payeeFormat,":t","#")}' scope="request"></mba:set>
<c:set var="delim" value="#" scope="request"></c:set>
{

<mba:set value="${ValueObject8}" var="billers" ></mba:set>
	
			"billerName":"<mba:out value="${billers.billerName}"/>",
					 
					
			"billerTypeDesc":"<mba:out value="${billers.billerDesc}"/>",
					
			"billerNickName":"<mba:out name="NickName" object="cache" />",
					
			"subscriptionDate":"<mba:out value="${billers.subscriptionDate}"/>",
					 "consumer":"<mba:out value="${consumerCode}"/>",
					
			"autoPayRequired":"<mba:out name="AutoPayRequired" object="cache" />",
					 
			<mba:set var="autoPay" value="Y"></mba:set>
	<mba:set var="autoPayRq" value="${cm.cache['AUTO_PAY_REQUIRED']}"></mba:set>
	<mba:choose>
	<mba:when test="${autoPayRq eq autoPay}">
	
	
	"autoPayMode":"<mba:out name="AutoPayMode" object="cache" />",
					 
				
	<mba:set var="autoPayMode" value="L"></mba:set>
	<mba:set var="autoPayM" value="${cm.cache['AUTO_PAY_MODE']}"></mba:set>
	<mba:choose>
	<mba:when test="${autoPayM eq autoPayMode}">
	"billerLimitAmount":"<mba:out name="LimitAmount" object="cache" />",
	 
	</mba:when>
	</mba:choose>
	
"debitAccount":"<mba:out name="DebitAccount" object="cache" entity="ACCOUNTID" />",
					 
					
	</mba:when>
	</mba:choose>		
	
	"payeeFormat":[		
	<c:set var ="fields" value="${fn:split(payeeFormat,':t')}" />
	<c:if test="${fn:length(fn:trim(payeeFormat))>0}" > 
		<c:forEach items="${fields}" var="field" varStatus="i">
			<mba:choose>
<mba:when test='${i.last}'>
{
"field":"${fn:trim(fn:split(field,'|')[0])}",
					
"consumerCode":"<mba:out value="${billers.consumerCode}"/>"
			}
</mba:when>
<mba:otherwise>
	{
"field":"${fn:trim(fn:split(field,'|')[0])}",
					
"consumerCode":"<mba:out value="${billers.consumerCode}"/>"
},
				
	</mba:otherwise>
			</mba:choose>	
					
		</c:forEach>
		</c:if>
		],
	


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
	      	"ID_SERVICE_PROVIDER:<mba:out value="${billers.billerName}"/>",
			"ID_NICKNAME:<mba:out name="NickName" object="cache" />",
			"<mba:out value="${PAYEE_FORMAT_LABLE}"/>:<mba:out value="${billers.consumerCode}"/>",
			<mba:if test="${MAX_AMT_FLG eq 'N'}">
			 "ID_SETMAXAMNT:No",
			</mba:if>
			<mba:if test="${MAX_AMT_FLG eq 'Y'}">
			 "ID_SETMAXAMNT:Yes",
			 "ID_MAXAMNT:KES <mba:out name="MAX_AMT" object="cache" />"
			</mba:if>		   
	    ],
"auth":"<mba:authorization/>",	
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
			
}
	