<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"message":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	"accountNumber":"<mba:out name="ACCOUNTID" object="cache" entity="ACCOUNTID" />",
	"accountNickname":"<mba:out value="${ValueObject1[account_input2].accountNickName}" />",
	"debitCardNumber":"<mba:out	name="CARDNUMBER" object="cache" entity="DEBITCARDNO"/>",
	"nameOnCard":"${ValueObject4[debitcard].CARDNAME}",
    "status":"${ValueObject4[debitcard].CARDSTATUS}",

	"debitCardNewLimitsList" : [
		<mba:forEach items="${NEWLIMTSMAP }" var="variable" varStatus="position">
		<mba:choose>
			<mba:when test='${position.last}'>
				{
					"mode": "${variable.key }",
					"newLimit": "<mba:out value="${cfn:split(variable.value,' ')[0]}" />",
					"newLimitCurrency": "${cfn:split(variable.value,' ')[1]}"
				}
				</mba:when>
				<mba:otherwise>
				{
					
		       		"mode": "${variable.key }",
					"newLimit": "<mba:out value="${cfn:split(variable.value,' ')[0]}" />",
					"newLimitCurrency": "${cfn:split(variable.value,' ')[1]}"
				       	
	       		},
			</mba:otherwise>
			</mba:choose>
			</mba:forEach>
			],
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}