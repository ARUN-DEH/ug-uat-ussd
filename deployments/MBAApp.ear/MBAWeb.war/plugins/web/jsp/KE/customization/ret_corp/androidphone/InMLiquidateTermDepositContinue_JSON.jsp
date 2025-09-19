<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
    {
    
         "depositAccount":"<mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/>",
	    "amount":"<mba:out name="AMOUNT" object="cache" />",
	    "date":"<mba:out name="BREAKING_DATE" object="cache" />",
	    "DepositToAccount":"<mba:out name="To_Account" object="cache" />",
	    "ChargeAccount":"<mba:out name="ChargeAccount" object="cache" />",
     	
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
	                    <mba:cget var="date" name="TXN_DATE_FROM_day"/>                                                
						<mba:cget var="month" name="TXN_DATE_FROM_month"/>                                         
						<mba:cget var="year" name="TXN_DATE_FROM_year"/>                                               
						<mba:set var="txnDate" value="${date}${month}${year}" />                                                
						<mba:set var="existingFormat" value="ddMMyyyy" />
						<mba:cget var="accIndex" name="Deposit_Account"/>
						<mba:cget var="toAccIndex" name="To_Account"/>
					    <mba:cget var="DepAccountVO" name="ValueObject2"/>
					    <mba:set var="selectedAccountList" value="${DepAccountVO[accIndex]}"/>
					    <mba:set var="selectedToAccountList" value="${DepAccountVO[toAccIndex]}"/>
					    "ID_SEL_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",
					    
					    <mba:cget var="accIndex" name="To_Account"/>
					    <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
					    <mba:set var="selectedtoAccountList" value="${OpeAccountVO[accIndex]}"/>
					    "ID_DEP_TO_ACCOUNT:<mba:out value="${ selectedtoAccountList.accountNumber}"/>",
					    
						<mba:cget var="accIndex" name="ChargeAccount"/>
					    <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
					    <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
					    "ID_CHRG_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",
					    "ID_BREAKING_DATE:${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],txnDate,existingFormat)}",
						"ID_AMOUNT:<mba:out name="AMOUNT" object="cache" />"	    
					],
						
        "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	    "mbParam":"<mba:mbparam/>"
	}