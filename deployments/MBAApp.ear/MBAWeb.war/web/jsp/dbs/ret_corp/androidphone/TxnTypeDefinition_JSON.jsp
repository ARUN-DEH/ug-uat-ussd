<%@ include file="CommonInclude.jsp"%>
{
"txnType":"${TxnTypeDefinitionResponse.getTXNTYPE()}",

"counterPartyAccountCurrency":"${TxnTypeDefinitionResponse.getCPACCCRN()}",
"counterPartyBankType":"${TxnTypeDefinitionResponse.getCPBANKTYPE()}",
"counterPartyType":"${TxnTypeDefinitionResponse.getCPTYPE()}",

"network":"${TxnTypeDefinitionResponse.getNETWORK()}",
"txnCurrency":"${TxnTypeDefinitionResponse.getTXNCRN()}",
"recurringFrequency":"${TxnTypeDefinitionResponse.getRECURRINGFREQ()}",

"hotPayment":"${TxnTypeDefinitionResponse.getHOTPAYMENTALLOWED()}",
"scheduledPayment":"${TxnTypeDefinitionResponse.getSCHEDULINGALLOWED()}",
"recurringPayment":"${TxnTypeDefinitionResponse.getRECURRINGALLOWED()}",

"termsAndConditionsFlag":"${TxnTypeDefinitionResponse.getTERMSANDCONDFLAG()}",
"paymentNotification":"${TxnTypeDefinitionResponse.getNOTIFICATIONREQUIRED()}",

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}