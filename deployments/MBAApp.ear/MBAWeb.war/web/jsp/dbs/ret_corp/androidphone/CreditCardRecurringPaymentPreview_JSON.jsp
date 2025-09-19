<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{



"accountNumber":"<mba:out value="${ValueObject1[DEBIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" />",
	
"creditCardNo":"<mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO" />",
"entryAmt":"${ENTRY_AMT}",
"txnCurrency":"${TXN_CRN}",
"exchangeRate":"${EXCHANGE_RATE}",
"txnDate":"<mba:transactionDate tagName="TXN_DATE"/>",
<mba:cget var="freqType" name="REC_FREQ"/>
<mba:set var="freqDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'MDMF',freqType)}" />
"frequency":"${freqDesc}",
"frequencyDays":"${FREQ_IN_DAYS}",

<mba:cget var="holCrit" name="HOLIDAY_CRITERIA"/>
 <mba:set var="holCritDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'HOL',holCrit)}" />
 "holCrit":"${holCritDesc}",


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