<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
    "accountCategory":"<mba:out name="ACCOUNT_CATEGORY_DESCRIPTION" object="cache"/>",	
	"accountType": "<mba:out name="ACCOUNT_TYPE_DESCRIPTION" object="cache"/>",
	"accountNickName": "<mba:out name="ACCOUNT_NICKNAME" object="cache" />",
	"accountName": "<mba:out name="ACCOUNT_NAME" object="cache" />",
	"accountId": "<mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID" />",
	"loanSanctionDate": "<mba:out name="SANCTION_DATE" object="cache"/>",
	"loanPeriodMonths": "<mba:out name="LOAN_PERIOD_MONTHS" object="cache"/>",
	"loanPeriodDays": "<mba:out name="LOAN_PERIOD_DAYS" object="cache"/>",
	"sanctionAmount": "<mba:out name="SANCTION_AMT" object="cache"/>",
	"interestRate": "<mba:out name="INTEREST_RATE" object="cache"/>",
	"overDueAmount": "<mba:out name="OVERDUE_AMT" object="cache"/>",
	"emiAmount": "<mba:out name="INSTALLMENT_AMT" object="cache"/>",
	"disbursedAmount": "<mba:out name="DISBURSE_AMT" object="cache"/>",
	"nextEMIDate": "<mba:out name="NEXT_INSTALLMENT_DATE" object="cache"/>",
	"liabilityAmt" :"<mba:out name="LIABILITY_AMT" object="cache"/>",
	"accountOpenDate" :"<mba:out name="ACCOUNT_OPEN_DATE" object="cache"/>",
	"currency":"<mba:out name="CURRENCY_CODE" object="cache"/>",
	"branchDesc":"<mba:out name="BRANCH_DESC" object="cache"/>",
	"loanEndDate":"<mba:out name="LOAN_END_DATE" object="cache"/>",
	"sessKey": "<mba:out name="SESSION_KEY" object="cache"/>",
	"noOfPaymentsMade":"<mba:out name="NUMBER_OF_PAYMENTS_MADE" object="cache"/>",
	"accountStatus":"<mba:out name="ACCOUNT_STATUS_DESCRIPTION" object="cache"/>",
	"lastRepaymentDate":"<mba:out name="LAST_REPAYMENT_DATE" object="cache"/>",
	"totalPaidAmt":"<mba:out name="TOTAL_AMOUNT_PAID_BACK_TO_DATE" object="cache"/>",
	"principleOverDue":"<mba:out name="PRINICIPLE_OVERDUE" object="cache"/>",
	"modeOfOperation":"<mba:out name="MODE_OF_OPERATION" object="cache"/>",
	"maxRecordsForMiniStatement":"<mba:out value="${MaxRecordsForMiniStatement}"/>",
	"maxDateRangeForTransHistory":"<mba:out value="${MaxDateRangeTransHistory}"/>",
	"mbParam": "<mba:mbparam/>"

}