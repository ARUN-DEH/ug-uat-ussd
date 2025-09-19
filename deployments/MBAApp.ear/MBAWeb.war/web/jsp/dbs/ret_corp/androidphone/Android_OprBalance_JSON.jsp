<%@ include file="CommonInclude.jsp" %>
<mba:set var="oprbalance" value="${ValueObject10}"/>
{
	"accountStatus": "<mba:out value="${oprbalance.accountStatus}"/>",
	"accountType": "<mba:out value="${oprbalance.accountType}"/>",
	"accountNickName": "<mba:out value="${oprbalance.accountNickName}"/>",
	"accountLedgerBalance": "<mba:out value="${oprbalance.ledgerBalance}"/>",
	"accountName": "<mba:out value="${oprbalance.accountName}"/>",
	"currency": "<mba:out value="${oprbalance.currencyCode}"/>",
	"branchDesc": "<mba:out value="${oprbalance.branchDesc}"/>",
	"customerType": "<mba:out value="${oprbalance.customerType}"/>",
	"productCategory": "<mba:out value="${oprbalance.accountCategory}"/>",
	"accountOpeningDate": "<mba:out value="${oprbalance.accountOpeningDate}"/>",
	"interestEarned": "<mba:out value="${oprbalance.creditAccruedInterest}"/>",
	"availableBalance": "<mba:out value="${oprbalance.availableBalance}"/>",
	"effectiveBalance": "<mba:out value="${oprbalance.effectiveBalance}"/>",
	"unclearAmount": "<mba:out value="${oprbalance.unclearBalance}"/>",
	"modeOfOperation": "<mba:out value="${oprbalance.modeOfOperation}"/>",
	"lienAmount": "<mba:out value="${oprbalance.lienBalance}"/>",
	"pendingCardAuthorization": "<mba:out value="${oprbalance.debitCardAuthorization}"/>",
	"sanctionLimit": "<mba:out value="${oprbalance.sanctionLimit}"/>",
	"drawingPower": "<mba:out value="${oprbalance.drawingPower}"/>",
	"overDueLiability": "<mba:out value="${oprbalance.debitAccruedInterest}"/>",
	"maxRecordsForMiniStatement":"<mba:out value="${MaxRecordsForMiniStatement}"/>",
	"maxDateRangeForTransHistory":"<mba:out value="${MaxDateRangeTransHistory}"/>",
	"sessKey": "<mba:out name="SESSION_KEY" object="cache"/>",
	
	"mbParam": "<mba:mbparam/>"
}