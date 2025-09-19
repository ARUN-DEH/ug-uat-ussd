<%@ include file="CommonInclude.jsp" %>
{
	
"transferStatusMessage" : "<mba:out name="MESSAGE_DESCRIPTION" object="cache"/>",

<mba:set var="account" value="${ValueObject8}"></mba:set>
"fromAccountId":"<mba:out value="${account.accountNumber}" entity="ACCOUNTID"/>",

<mba:set var="account" value="${ValueObject9}"></mba:set>
"toAccountId":"<mba:out value="${account.accountNumber}" entity="ACCOUNTID"/>",


"entryAMT":"<mba:out name="ENTRY_AMT" object="cache" />",

"txnDate":"<mba:out name="TXN_DATE_DISPLAY" object="cache" />",

"txnCurrency":"<mba:out name="TXN_CRN" object="cache" />",

"recFreq":"<mba:out name="REC_FREQ_DISPLAY" object="cache" />",

"recNdays":"<mba:out name="REC_NDAYS" object="cache" />",

"recNoInstall":"<mba:out name="REC_INSTLMNT" object="cache" />",

"holCrit":"<mba:out name="HOL_CRIT_DISPLAY" object="cache" />",

"exchangeRate":"<mba:out name="EXCHANGE_RATE" object="cache" />",

"remarks":"<mba:out name="REMARKS" object="cache" />",

"sessKey" :"<mba:out name="SESSION_KEY" object="cache"/>",

"mbParam":"<mba:mbparam/>"


}