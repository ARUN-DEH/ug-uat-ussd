<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
	{
	
			"openFixedDipositeResponse":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
			
			 "name":"<mba:out object="cache" name="UserName" scope="session"/>",
			
	<mba:set var="onlineflag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ONLINE_FLAG']}" />
	 <mba:set var="offlineflag"  value="${requestScope['UI_CACHE_MANAGER'].cache['OFFLINE_FLAG']}" />
	 
	  <mba:if test="${onlineflag=='Y'}">
	  	 <mba:if test="${offlineflag!='Y'}"> 
	 		 <mba:if test="${requestScope['UI_CACHE_MANAGER'].cache['DEPOSIT_ACCOUNTNO']!=''}">  
	
	
					 "depositeAccount":"<mba:out name="DEPOSIT_ACCOUNTNO" object="cache" />",
					
					 "maturityAmount":"<mba:out name="MATURITY_AMOUNT" object="cache" />",
					
					 "maturityDate":"<mba:out name="MATURITY_DATE" object="cache" />",
					 
					 </mba:if>
 			</mba:if> 
 	</mba:if>
					 			  					
					 "depositAmount":"<mba:out name="AMOUNT" object="cache" />",
					
					 "debitAccount":"<mba:out name="Debit_Account" object="cache" />",
					 
					 "accountNickName": "<mba:out value="${ACCOUNT_NICKNAME}"/>", 
					 
					 "idenNumber":"<mba:out name="IDNO" object="cache" />",
					 
					 "date":"<mba:out name="DATE" object="cache" />",
					 
					 "branch":"<mba:out name="BRANCH" object="cache" />",
					
					 "taxOperative":"<mba:out name="TaxOperative" object="cache" />",
					 
					 "transferProccedTo":"<mba:out name="TRANSFERTYPE" object="cache" />", 
							  
					 <mba:set var="renewal"  value="${requestScope['UI_CACHE_MANAGER'].cache['Inflow']}" />
					 
					 <mba:if test="${empty renewal}">
   						 <mba:set var="renewal"  value="${requestScope['UI_CACHE_MANAGER'].cache['Outflow']}" />
						</mba:if>	
							<mba:forEach items="${ValueObject5}" var="inflow" varStatus="position">
							<mba:set var="inflowCode" value="${inflow.code}" />
						<mba:if test='${renewal eq inflowCode}'>
								"principleMaturity":"<mba:out value="${inflow.description}" />",
						</mba:if>
						</mba:forEach>
					
					 "renew":"<mba:out name="PrincipalMaturity" object="cache" />",					

					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					
 					 "mbParam":"<mba:mbparam/>"
  
  }
	