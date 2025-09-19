<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{	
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
	
     "Amount":"<mba:out name="ENTRY_AMT" object="cache"/>",
   "DebitAccount":"<mba:out name="DEBIT_ACCOUNT" object="cache"/>",
   "Frequency Type":"<mba:out name="FREQ_TYPE" object="cache"/>",
   "Currency":"<mba:out name="TXN_CRN" object="cache"/>",
   "agentID":"<mba:out name="TO_ACCOUNT_NO" object="cache"/>",
    "Remarks":"<mba:out name="REMARKS" object="cache"/>",
   



 
						<mba:cget var="accIndex" name="DEBIT_ACCOUNT"/>
						"accIndex":"${accIndex}",
						
	           <mba:cget var="OprAccountVO" name="ValueObject1"/>
	        
	           
	          <mba:set var="selectedDebitAccountList" value="${OprAccountVO[accIndex]}"/>
	      
	          
	          "selectedDebitAccount":"<mba:out value="${selectedDebitAccountList.accountNumber}"/>",
							 
							
	
	"confirmPageData" : [
	
	                       <mba:cget var="accIndex" name="DEBIT_ACCOUNT"/>
                            <mba:cget var="OpeAccountVO" name="ValueObject1"/>
                        <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                       "Account_Number:<mba:out value="${selectedAccountList.accountNumber}"/>",
	                     "Amount:<mba:out name="ENTRY_AMT" object="cache"/>",
                         <%-- "Frequency Type:<mba:out name="FREQ_TYPE" object="cache"/>", --%>
                          "Currency:<mba:out name="TXN_CRN" object="cache"/>",
                          
                         
                        	                           
                          
                        <mba:if test="${PAYBILL_TXN_TYPE eq 'PB'}">
                           	    "Transaction Type:Pay Bill",
                        		"Business No:<mba:out name="TO_ACCOUNT_NO" object="cache"/>",
                        		"Consumer Acc:<mba:out name="CONSUMER_ACCOUNT" object="cache"/>",
                        		
                       	</mba:if>
                       <mba:if test="${PAYBILL_TXN_TYPE eq 'GS'}">
                                "Transaction Type:Buy Goods & Service",
                        	    "TILL No:<mba:out name="TO_ACCOUNT_NO" object="cache"/>",
                       </mba:if>
                         <%--   "AGENT_ID:<mba:out name="TO_ACCOUNT_NO" object="cache"/>", --%>
                            "REMARKS:<mba:out name="REMARKS" object="cache"/>",  
                           
                           
                           <mba:if test="${UserType eq '2'}">
                        	<mba:cget var="accIndex" name="CHARGE_ACCOUNT_ARRAY_ID"/>
                            <mba:cget var="OpeAccountVO" name="ValueObject1"/>
                        	<mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                       		"ID_CHRG_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",
                       </mba:if>
                        
	          
	          
	          <mba:cget var="FREQ_TYPE_INDEX" name="FREQ_TYPE"/>
          
<mba:set var="FREQ_TYPE_DESC" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FRQT',FREQ_TYPE_INDEX)}" />
 <%-- "PAYMENTTYPE:${FREQ_TYPE_DESC}", --%>
"ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>",
	                  
					], 
		
		
		"auth":"<mba:authorization />",
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}