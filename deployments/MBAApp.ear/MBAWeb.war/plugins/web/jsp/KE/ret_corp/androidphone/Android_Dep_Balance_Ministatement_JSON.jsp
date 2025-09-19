<%@ include file="CommonInclude.jsp" %>

{
	"accountStatus": "<mba:out name="ACCOUNT_STATUS" object="cache" />",
	"accountID": "<mba:out name="ACCOUNT_ID" object="cache" />",
	"accountName": "<mba:out name="ACCOUNT_NAME" object="cache" />",
	"accountCurrency": "<mba:out name="CURRENCY_CODE_DESCRIPTION" object="cache" />",
	"branch": "<mba:out name="BRANCH_DESC" object="cache" />",
	"productCategory": "<mba:out name="ACCOUNT_CATEGORY_DESCRIPTION" object="cache" />",
	"accountType": "<mba:out name="ACCOUNT_TYPE_DESCRIPTION" object="cache"/>",
	"accountNickName": "<mba:out name="ACCOUNT_NICKNAME" object="cache" />",
	"accountLedgerBalance": "<mba:out name="LEDGER_BAL" object="cache"/>",
	"tenurePeriodMonths": "<mba:out name="DEP_PERIOD_MONTHS" object="cache"/>",
	"tenurePeriodDays": "<mba:out name="DEP_PERIOD_DAYS" object="cache"/>",
	"maturityAmount": "<mba:out name="MATURITY_AMOUNT" object="cache"/>",
	"maturityDate": "<mba:out name="MATURITY_DATE" object="cache"/>",
	"interestRate": "<mba:out name="INTEREST_RATE" object="cache"/>",
	"autoRenewal": "<mba:out name="AUTO_RENEW_DESCRIPTION" object="cache"/>",
	"autoRenewMonth": "<mba:out name="AUTO_RENEW_MONTH" object="cache"/>",
	"autoRenewDays": "<mba:out name="AUTO_RENEW_DAY" object="cache"/>",
	"renewalsDone": "<mba:out name="AUTO_RENEW_COUNTER" object="cache"/>",
	"autoClosure": "<mba:out name="AUTO_CLOSURE" object="cache"/>",
	"modeOfOperation": "<mba:out name="MODE_OF_OPERATION" object="cache"/>",
	"repaymentAccountCurrency": "<mba:out name="CURRENCY_CODE_DESCRIPTION" object="cache"/>",
	"accountOpenDate": "<mba:out name="ACCOUNT_OPEN_DATE" object="cache"/>",
	"depositAmount": "<mba:out name="DEPOSIT_AMOUNT" object="cache"/>",
	"autoRenew": "<mba:out name="AUTO_RENEW" object="cache"/>",
	"repaymentAccountNumber": "12345678",
	"interestAccured": "10",
	"interestPaid": "7",
	"sessKey": "<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam": "<mba:mbparam/>"

}