<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<c:set var="Service"  value="${requestScope['UI_CACHE_MANAGER'].cache['ServiceProvider']}" />
<c:set var="Mode"  value="${requestScope['UI_CACHE_MANAGER'].cache['RechargeMode']}" />
<c:set var="CCircle"  value="${requestScope['UI_CACHE_MANAGER'].cache['CircleDisplay']}" />
<c:set var="Account"  value="${requestScope['UI_CACHE_MANAGER'].cache['DEBIT_ACC']}" />
<c:set var="delim" value="|" scope="request"></c:set>

"mobileNo":"<mba:out name="Mobno" object="cache" />",
"serviceProvider":"${fn:split(Service,delim)[0] } ",
"circle":"${CCircle} ",
"rechargeMode":"${fn:split(Mode,delim)[0] } ",
"debitAccount":"<mba:out value="${fn:split(Account,delim)[0]}" entity="ACCOUNTID"/>",


"homeCurrency":"<mba:out name="HOME_CURRENCY" object="cache" />", 
"entryAmt":"<mba:out name="ENTRY_AMT" object="cache" />",
	
"mbTxnType":"<mba:out name="MB_TXN_TYPE" object="cache" />",
"auth":"<mba:authorization/>",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}