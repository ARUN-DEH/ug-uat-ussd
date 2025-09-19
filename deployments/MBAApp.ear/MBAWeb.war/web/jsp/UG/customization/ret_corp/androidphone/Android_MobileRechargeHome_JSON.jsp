<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>


<mba:out name="ServiceProviderDropDown" object="cache"/>,
	
<mba:out name="RechargeModesDropdown" object="cache"/>,


<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>


							
							"regMobileNo":"<mba:out name="MOBILE_NUMBER" object="context"  />",
							
							"homeCurrency":"<mba:out name="HOME_CURRENCY" object="cache"/>",
	"currencyList" : [
	<mba:forEach items="${CURRENCYLIST}" var="currencyVariable" varStatus="currencyPosition">
			{
				"currencyCode":"<mba:out value="${currencyVariable.code}"  />",	
				<mba:choose>
					<mba:when test="${currencyVariable.code  eq HOME_CURRENCY}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"currencyDesc":"<mba:out value="${currencyVariable.description}" />"
			}${currencyPosition.last?'':',' }		
		</mba:forEach>
			],


"fromAccounts":[

						<mba:forEach items="${PMTACCOUNTS}" var="accounts" varStatus="position">
				       	<mba:choose>
						<mba:when test="${position.last}">
							{
					       	 	   "accountNo":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
							"accountBalance": "<mba:out value="${cfn:replace(accounts.accountBalance,'|',' ')}"/>",
							"index":"<mba:out value="${position.index}"/>"
							}
							</mba:when>
							<mba:otherwise>
							{
				       	   		 "accountNo":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
							"accountBalance": "<mba:out value="${cfn:replace(accounts.accountBalance,'|',' ')}"/>",
							"index":"<mba:out value="${position.index}"/>"
							},
							</mba:otherwise>
							</mba:choose>
							</mba:forEach>
			],
			
			
			
					

	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
