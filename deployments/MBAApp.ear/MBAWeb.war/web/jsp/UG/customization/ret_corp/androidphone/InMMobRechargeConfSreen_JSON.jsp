<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<c:set var="Service"  value="${requestScope['UI_CACHE_MANAGER'].cache['ServiceProvider']}" />
<c:set var="Mode"  value="${requestScope['UI_CACHE_MANAGER'].cache['RechargeMode']}" />
<c:set var="CCircle"  value="${requestScope['UI_CACHE_MANAGER'].cache['CircleDisplay']}" />
<c:set var="Account"  value="${requestScope['UI_CACHE_MANAGER'].cache['DEBIT_ACC']}" />
<c:set var="delim" value="|" scope="request"></c:set>

"mobileNo":"<mba:out name="Mobno" object="cache" />",
"serviceProvider":"${fn:split(Service,delim)[2] } ",
"circle":"${CCircle} ",
"rechargeMode":"${fn:split(Mode,delim)[0] } ",
"debitAccount":"<mba:out value="${fn:split(Account,delim)[0]}" entity="ACCOUNTID"/>",
"MOBILE_NO":"<mba:out name="Mobno" object="cache" />",
"UTILITY_SERVICE":"<mba:out name="ServiceProvider" object="cache" />",
"NARRATION":"<mba:out name="NARRATION" object="cache" />",
"homeCurrency":"<mba:out name="HOME_CURRENCY" object="cache" />", 
"entryAmt":"<mba:out name="ENTRY_AMT" object="cache" />",
"mbTxnType":"<mba:out name="MB_TXN_TYPE" object="cache" />",
"selectedCurrency":"<mba:out name="SELECTED_CURRENCY" object="cache" />",



					<mba:cget var="accIndex" name="DEBIT_ACCOUNT"/>
           <mba:cget var="OprAccountVO" name="ValueObject1"/>
          <mba:set var="selectedAccountList" value="${OprAccountVO[accIndex]}"/>
          "selectedAccount":"<mba:out value="${selectedAccountList.accountNumber}"/>",
						

"confirmPageData" : [
					     	
							
					"ID_MOBILE_NUMBER:<mba:out name="Mobno" object="cache" />",
					"Service Provider:${fn:split(Service,delim)[0] }",				    
					"Amount:<mba:out name="SELECTED_CURRENCY" object="cache" /> <mba:out name="ENTRY_AMT" object="cache" />",
					"Debit Account:<mba:out value="${selectedAccountList.accountNumber}"/>",
					"Charges:0.0",
					"Narration:<mba:out name="NARRATION" object="cache" />"	,
					"Tentative Exchange Rate:<mba:out name="EXCHANGE_RATE_STRING" object="cache" />"
									
					],  
"auth":"<mba:authorization />",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}