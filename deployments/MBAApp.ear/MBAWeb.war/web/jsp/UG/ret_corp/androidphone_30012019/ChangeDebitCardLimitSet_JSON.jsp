<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

{
	"debitCardNumber":"<mba:out value="${ValueObject3[debitcard]}"  entity="DEBITCARDNO"/>",
	"nameOnCard":"${ValueObject4[debitcard].CARDNAME}",
    "status":"${ValueObject4[debitcard].CARDSTATUS}",

	"debitCardLimitsList" : [
		<mba:forEach items="${LIMITSMAP}" var="variable" varStatus="position">
		<mba:set var="stdLimit" value="${cfn:split(variable.value,'|')[0]}"/>
		<mba:set var="newLimit" value="${cfn:split(variable.value,'|')[1]}"/>
		<mba:choose>
			<mba:when test='${position.last}'>
				{
					"mode": "<mba:out value="${variable.key}" />",
					"standardLimit":"${cfn:split(stdLimit,' ')[0]}",
					"standardLimitCurrency":"${cfn:split(stdLimit,' ')[1]}",
					"newLimit":"${cfn:split(newLimit,' ')[0]}",
					"newLimitCurrency":"${cfn:split(newLimit,' ')[1]}"
	
				}
				</mba:when>
				<mba:otherwise>
				{
					
		       		"mode": "<mba:out value="${variable.key}" />",
					"standardLimit": "${cfn:split(stdLimit,' ')[0]}",
					"standardLimitCurrency":"${cfn:split(stdLimit,' ')[1]}",
					"newLimit":"${cfn:split(newLimit,' ')[0]}",
					"newLimitCurrency":"${cfn:split(newLimit,' ')[1]}"
				       	
	       		},
			</mba:otherwise>
			</mba:choose>
			</mba:forEach>
			],
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}