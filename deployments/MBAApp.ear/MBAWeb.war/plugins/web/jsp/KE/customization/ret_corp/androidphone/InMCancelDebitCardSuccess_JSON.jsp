<%@ include file="CommonInclude.jsp"%>
{
"message":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
"accountNumber":"<mba:out name="ACCOUNTID" object="cache" entity="ACCOUNTID" />",
<mba:set var="accountDetails" value="${ValueObject1[account_input2]}"/>
 "accountNickname":"${accountDetails.accountNickName}",
"cardNumber":"<mba:out name="CARDNUMBER" object="cache" entity="DEBITCARDNO" />",
"reasonDescription":"
<mba:out value="${RCDC[reason_input].description }" />
",
<mba:if test="${REGISTER_DEBITCARD eq 'Y'}">
      "address1":"<mba:out name="ADDRESS1" object="cache" />",
	"address2":"<mba:out name="ADDRESS2" object="cache" />",
	"address3":"<mba:out name="ADDRESS3" object="cache" />",
	 "city":"<mba:out name="CITY" object="cache" />",
        "state":"<mba:out name="STATE" object="cache" />",
	"country":"<mba:out name="COUNTRY" object="cache" />",
</mba:if>

 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
	
}