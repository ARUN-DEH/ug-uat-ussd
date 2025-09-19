<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
		"blockPrepaidCardSuccessMessage":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
		"accountNumber":"<mba:out name="ACCOUNTID" object="cache" entity="ACCOUNTID"/>",
		<mba:set var="accountDetails" value="${ValueObject1[account_input2]}"/>
        "accountNickname":"${accountDetails.accountNickName}",
		"nameOnCard":"${ValueObject4[card_number_input].CARDNAME}",
		"prepaidCardNumber":"<mba:out value="${ValueObject3[card_number_input] }"  entity="DEBITCARDNO"/>",
		"reason":"${RBAD[reason_input].description }",
		 "status":"${ValueObject4[card_number_input].CARDSTATUS}",
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}