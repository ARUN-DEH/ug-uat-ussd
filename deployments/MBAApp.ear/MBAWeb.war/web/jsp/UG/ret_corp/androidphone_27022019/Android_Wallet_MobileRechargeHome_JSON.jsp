<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>


<mba:out name="ServiceProviderDropDown" object="cache"/>,
	
<mba:out name="RechargeModesDropdown" object="cache"/>,


<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>

"fromAccounts":[

						<mba:forEach items="${WALLET_ACCOUNTS_LIST}"  var="wallet" varStatus="walletPosition">
						
				       	<mba:choose>
						<mba:when test="${walletPosition.last}">
							{
					       	 	   "accountNo":"<mba:out value="${wallet.ACCTNUMBER}" entity="ACCOUNTID"/>",
							"accountBalance": "<mba:out value="${wallet.AVAILABLEBALANCE}"/>",
							"index":"<mba:out value="${walletPosition.index}"/>"
							}
							</mba:when>
							<mba:otherwise>
							{
				       	   		 "accountNo":"<mba:out value="${wallet.ACCTNUMBER}" entity="ACCOUNTID"/>",
							"accountBalance": "<mba:out value="${wallet.AVAILABLEBALANCE}"/>",
							"index":"<mba:out value="${walletPosition.index}"/>"
							},
							</mba:otherwise>
							</mba:choose>
							</mba:forEach>
			],
			
					
"homeCurrency":"<mba:out name="HOME_CURRENCY" object="cache"/>",
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
