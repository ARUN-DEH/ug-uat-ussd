<%@ include file="CommonInclude.jsp" %>
{
	"success":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	
	
	"userEnteredAmount":"<mba:out name="USERENTEREDAMOUNT" object="cache" />",
	"userChosenCurrencyDesc":"<mba:out name="USERCHOSENCURRENCYDESC" object="cache" />",	
	"loanStartDate":"<mba:out name="LOAN_START_DATE" object="cache" />",	
	"disbursementModeDesc":"<mba:out name="DISBURSEMENT_MODE_DESC" object="cache" />",
	"interestRateValue":"<mba:out name="INTEREST_RATE_VALUE" object="cache" />",
	"userChosenAccid":"<mba:out name="USERCHOSENACCID_LOAN" object="cache" entity="ACCOUNTID" />",
	"purpose":"<mba:out name="PURPOSE" object="cache" />",
	"principalPayModeDesc":"<mba:out name="PRINCIPAL_PAY_MODE_DESC" object="cache" />",
	  "prinPayAcc":"<mba:out name="PRIN_PAY_ACC" object="cache" entity="ACCOUNTID" />",
    "interestPayModeDesc":"<mba:out name="INTEREST_PAY_MODE_DESC" object="cache" />",
    "intPayAcc":"<mba:out name="INT_PAY_ACC" object="cache" entity="ACCOUNTID" />",
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}