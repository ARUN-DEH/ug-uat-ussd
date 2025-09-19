<%@ include file="CommonInclude.jsp" %>
{
"fromAccount":
			"<mba:out name="FromAccount" object="cache" entity="ACCOUNTID"/>",
"billerNickName":
			"<mba:out name="BILLER_NICK_NAME" object="cache" />",
"bilAmtRq":
			"<mba:out name="BilAmtRq" object="cache" />",
"dueDate":
			"<mba:out name="DUE_DATE" object="cache" />",
"txnDate":
			"<mba:out name="TXN_DATE" object="cache" />",
"textRemarks":
			"<mba:out name="TextRemarks" object="cache" />",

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

"auth":"<mba:authorization/>",					
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"

}