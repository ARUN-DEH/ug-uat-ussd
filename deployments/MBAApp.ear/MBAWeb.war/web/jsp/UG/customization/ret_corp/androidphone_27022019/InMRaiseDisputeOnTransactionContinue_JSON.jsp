<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>

    {
    
         "TypeOfAccount":"<mba:out name="TypeOfAccount" object="cache" />",
	    "OpeartiveAcc":"<mba:out name="OpeartiveAcc" object="cache" />",
	    "LoanAcc":"<mba:out name="LoanAcc" object="cache" />",
	    "DepositAcc":"<mba:out name="DepositAcc" object="cache" />",
	    "PrepaidCard":"<mba:out name="PrepaidCard" object="cache" />",
	    "CreditCard":"<mba:out name="CreditCard" object="cache" />",
	    "Remarks":"<mba:out name="Remarks" object="cache" />",
     	
	    "auth":"<mba:authorization/>",
	    <jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	 
	    <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_ONLINE']}" />
    	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_OFFLINE']}" />
	       
	  	
		"requestMode":"<mba:out name="FDB_SUBMIT_TO" object="cache" />",
		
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
			
	
	

           <mba:set var="opracc" value="${requestScope['UI_CACHE_MANAGER'].cache['OpeartiveAcc']}" />
    <mba:if test="${opracc ne ''}">
    <mba:cget var="accIndex" name="OpeartiveAcc"/>
                     <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                      <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                      "ID_ACCOUNT_NUM:<mba:out value="${selectedAccountList.accountNumber}"/>",
             
           </mba:if> 
	
	<mba:set var="depacc" value="${requestScope['UI_CACHE_MANAGER'].cache['DepositAcc']}" />
    <mba:if test="${depacc ne ''}">
    <mba:cget var="accIndex" name="DepositAcc"/>
                     <mba:cget var="DepAccountVO" name="ValueObject2"/>
                      <mba:set var="selectedAccountList" value="${DepAccountVO[accIndex]}"/>
                      "ID_ACCOUNT_NUM:<mba:out value="${selectedAccountList.accountNumber}"/>",
             
           </mba:if> 
           
            <mba:set var="lonacc" value="${requestScope['UI_CACHE_MANAGER'].cache['LoanAcc']}" />
    <mba:if test="${lonacc ne ''}">
    <mba:cget var="accIndex" name="LoanAcc"/>
                     <mba:cget var="LonAccountVO" name="ValueObject3"/>
                      <mba:set var="selectedAccountList" value="${LonAccountVO[accIndex]}"/>
                      "ID_ACCOUNT_NUM:<mba:out value="${selectedAccountList.accountNumber}"/>",
             
           </mba:if>  
    
    
    
	<mba:cget var="AccType" name="TypeOfAccount"/>
     <mba:set var="AccDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'DOT',AccType)}" />
                         "ID_ACNT_TYPE:${AccDesc}",
	
	
	
	
	
    
    <mba:set var="creditcard" value="${requestScope['UI_CACHE_MANAGER'].cache['CreditCard']}" />
    <mba:if test="${creditcard ne ''}">
    <mba:cget var="accIndex" name="CreditCard"/>
                     <mba:cget var="CreAccountVO" name="ValueObject4"/>
                      <mba:set var="selectedAccountList" value="${CreAccountVO[accIndex]}"/>
                      
                      "ID_CREDIT_CARD:<mba:out value="${selectedAccountList.accId}"/>",
             
           </mba:if>  
	   
    
     "ID_REMARKS:<mba:out name="Remarks" object="cache" />",
    
	    
	    
					],
						
        "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	    "mbParam":"<mba:mbparam/>"
	}