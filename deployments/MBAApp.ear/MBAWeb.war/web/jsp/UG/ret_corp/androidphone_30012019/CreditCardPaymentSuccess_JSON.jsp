<%@ include file="CommonInclude.jsp" %>
{

"ebResponseMsg":"<mba:out name="EB_RESPONSE_MSG" object="cache"/>",

	"accountNumber":"<mba:out value="${ValueObject1[DEBIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" />",
	
"creditCardNo":"<mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO" />",
"entryAmt":"${ENTRY_AMT}",
"txnCurrency":"${TXN_CRN}",
"exchangeRate":"${EXCHANGE_RATE}",
"txnDate":"<mba:transactionDate tagName="TXN_DATE"/>",
"frequency":"${DDMF_MAP[REC_FREQ]}",
"frequencyDays":"${FREQ_IN_DAYS}",
	
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
