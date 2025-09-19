<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"message":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	"accountNumber":"<mba:out name="ACCOUNTID" object="cache" entity="ACCOUNTID" />",
	"accountNickname":"<mba:out value="${ValueObject1[account_input2].accountNickName}" />",
	"debitCardNumber":"<mba:out	name="CARDNUMBER" object="cache" entity="DEBITCARDNO"/>",
	"nameOnCard":"${ValueObject4[debitcard].CARDNAME}",
    "status":"${ValueObject4[debitcard].CARDSTATUS}",

	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}