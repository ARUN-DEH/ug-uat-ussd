<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{	
	
	<mba:if test="${StopSelect eq 'I'}">

	"immediatePaymentDueOn":"<mba:out name="STOP_INSTANCE" object="cache" />",
					
	</mba:if>
	
				<mba:cget var="checkSingleRec" name="FrequencyType"/>
				
				<mba:choose>
				<mba:when test="${checkSingleRec eq 'R'}">
						<mba:cget var="transactionsList" name="RecurringTxnListREC"/>
				</mba:when>
				<mba:otherwise>
						<mba:cget var="transactionsList" name="ScheduledTxnListREC"/>
				</mba:otherwise>
				</mba:choose>
				
				<mba:cget var="TxnIndex" name="SELECTED_TXN"/>
	
				<mba:set var="txnRecord" value="${transactionsList[TxnIndex]}"/>
				
				<mba:choose>
							<mba:set var="destAccount"  value="${txnRecord.destinationAccountId}" />
							<mba:when test="${fn:contains(destAccount,'|')}">							
							"toAccount":"<mba:out value="${fn:split(destAccount,'|')[0]}" entity="ACCOUNTID" />",
							"nickName":"",
							</mba:when>
							<mba:otherwise>
							"nickName":"<mba:out value="${txnRecord.destinationDetail}"/>",
							"toAccount":"",
							</mba:otherwise>
							</mba:choose>
							"fromAccount":"<mba:out value="${txnRecord.initiatorsAccountId}" entity="ACCOUNTID" />",
							"txnDate":"<mba:out value="${txnRecord.transactionDate}"/>",
							"txnAmount":"<mba:out value="${txnRecord.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecord.transactionCurrency}"/>",
							"txnStatus":"<mba:out value="${txnRecord.transactionStatusDescription}"/>",
							"txnReferenceId":"<mba:out value="${txnRecord.referenceId}"/>",
							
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


	"auth":"<mba:authorization />",
	<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}