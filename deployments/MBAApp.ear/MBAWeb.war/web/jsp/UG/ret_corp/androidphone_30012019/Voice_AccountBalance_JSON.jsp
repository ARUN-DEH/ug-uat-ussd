<%@ include file="CommonInclude.jsp" %>

<mba:set var="accbalance" value="${ACCOUNT_BALANCE}"/>
{
	"accountNumber": "<mba:out value="${accbalance.accountNumber}"/>",
	"accountAvailableBalance": "<mba:out value="${accbalance.availableBalance}"/>",
	"accountNickName": "<mba:out value="${accbalance.accountNickName}"/>",	
	"mainAccountType": "<mba:out value="${accbalance.mainAccountType}"/>",
	"accountType": "<mba:out value="${accbalance.accountType}"/>",
	"acctBalance": "<mba:out value="${accbalance.acctBalance}"/>",
	"totalBalance": "<mba:out value="${accbalance.totalBalance}"/>",
	"balance": "<mba:out value="${accbalance.balance}"/>",	
	"sessKey": "<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam": "<mba:mbparam/>"
}
