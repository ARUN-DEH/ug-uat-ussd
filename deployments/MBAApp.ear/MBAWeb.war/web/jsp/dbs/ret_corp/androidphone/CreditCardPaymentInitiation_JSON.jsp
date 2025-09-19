<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

{
<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>	
	<mba:if test="${empty ACC_IDX}">
		<mba:set var="ACCIDX" value="0" />
	</mba:if>
	
	<mba:if test="${empty ACC_IDX_TYPE }">
		<mba:set var="ACCIDX_From" value="0" />
		<mba:set var="ACCIDX_To" value="0" />
	</mba:if>

	<mba:if test="${empty TO_INDEX }">
		<%cm.put("TO_INDEX","1"); %>
	</mba:if>
	
	
	<mba:if test="${empty FROM_INDEX }">
		<%cm.put("FROM_INDEX","1"); %>
	</mba:if>
	

	<mba:if test="${cfn:contains(ACC_IDX_TYPE, 'From')}">
		<mba:set var="ACCIDX_From" value="${cm.cache['ACC_IDX']}" />
		<%cm.put("FROM_INDEX",cm.get("ACC_IDX")); %>
		<mba:set var="ACCIDX_To" value="${cm.cache['TO_INDEX']}" />
	</mba:if>
	
	<mba:if test="${cfn:contains(ACC_IDX_TYPE, 'To')}">
	<mba:set var="ACCIDX_From" value="${cm.cache['FROM_INDEX']}" />
		<mba:set var="ACCIDX_To" value="${cm.cache['ACC_IDX']}" />
		<%cm.put("TO_INDEX",cm.get("ACC_IDX")); %>
	</mba:if>
	
	
		<mba:set var="TXN_MODE" value="${cm.cache['TXN_MODE']}"/>
		<mba:if test = "${empty TXN_MODE}">
			<%cm.put("TXN_MODE","Self"); %>
			<mba:set var="TXN_MODE" value="Self" />
		</mba:if>
						
"fromAccounts":[						
<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
{
		"accountNickName":"<mba:out value="${accounts.accountNickName}"/>",
		"accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
		"index":"<mba:out value="${position.index}"/>",
		"accountBalance": "<mba:out value="${cfn:replace(accounts.accountBalance,'|',' ')}"/>"
}${!position.last ? ',' : ''}
</mba:forEach>
],
	
<mba:choose>
<mba:when test="${empty(CREDIT_ACCOUNT)}">
"creditCard":[
<mba:forEach items="${ValueObject4}" var="creditCard" varStatus="position">
{
		"creditCardNo":"<mba:out value="${creditCard.cardNo}" entity="CREDITCARDNO" />",
		"index":"${position.index}"
}${!position.last ? ',' : ''}
</mba:forEach>
],
</mba:when>
<mba:otherwise>
"creditCard":[
				{
					"creditCardNo":"<mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO" />",
					"index":"0"
				}
			],
</mba:otherwise>
</mba:choose>

"totalAmountDue":"${ValueObject5.totalAmountDue}",
									
"currencyCode":[
<mba:forEach items="${CRN}" var="cocd" varStatus="position">
	{
		"currencyDescription":"${cocd.description}",
		"currencyCode":"${cocd.code}"
	}${!position.last ? ',' : ''}
</mba:forEach>
],
								
"paymentFrequency":[
<mba:forEach items="${REC_FRE}" var="fre" varStatus="position">
{
		"description":"${fre.description}",
		"paymentCode":"${fre.code}"
}
${!position.last ? ',' : ''}
</mba:forEach>
],
								
"holidayList":[
<mba:forEach items="${HOL}" var="cocd" varStatus="position">
{
		"description":"${cocd.description}",
		"holidayCode":"${cocd.code}"
}${!position.last ? ',' : ''}	
 </mba:forEach>
],
																	
"userType":"<mba:out name="USER_TYPE" object="cache" scope="session" />",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}
 