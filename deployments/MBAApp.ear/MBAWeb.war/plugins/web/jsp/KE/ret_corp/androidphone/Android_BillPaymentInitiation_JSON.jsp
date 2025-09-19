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
		<%//system.out.println("TO_INDEX-->"+cm.get("TO_INDEX")); %>
	</mba:if>
	
	
	<mba:if test="${empty FROM_INDEX }">
		<%cm.put("FROM_INDEX","1"); %>
		<%//system.out.println("FROM_INDEX-->"+cm.get("TO_INDEX")); %>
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
	

"fromAccountDetails":[
			<mba:forEach items="${ValueObject1}" var="account" varStatus="position">
					<mba:choose>
			<mba:when test='${position.last}'>
			{
				"accountNumber":"<mba:out value="${account.accountNumber}" entity="ACCOUNTID"/>",
				"fromAccountNumberValue":"<mba:out value="${account.accountNumber}" />",
				"fromAccountTypeValue":"<mba:out value="${account.accountType}" />",
				"fromAccountBankCodeValue":"<mba:out value="${account.bankCode}" />",
				"fromAccountBranchCodeValue":"<mba:out value="${account.branchCode}" />",
				"fromAccountCurrencyCodeValue":"<mba:out value="${account.currencyCode}" />",
				"fromAccountNickNameValue":"<mba:out value="${account.accountNickName}" />",
				"accountBalance": "<mba:out value="${cfn:replace(account.accountBalance,'|',' ')}"/>",
				"subAccountTypeDesc": "<mba:out value="${account.subAccountTypeToDescription}"/>",
				"value":"<mba:out value="${account.accountNumber}" />|<mba:out value="${account.accountType}" />|<mba:out value="${account.bankCode}" />|
				<mba:out value="${account.branchCode}" />|<mba:out value="${account.currencyCode}" />|<mba:out value="${account.accountNickName}" />",
				"fromAccountIndex":"<mba:out value="${position.index}" />"
			}
			</mba:when>
			<mba:otherwise>
				{
				"accountNumber":"<mba:out value="${account.accountNumber}" entity="ACCOUNTID"/>",
				"fromAccountNumberValue":"<mba:out value="${account.accountNumber}" />",
				"fromAccountTypeValue":"<mba:out value="${account.accountType}" />",
				"fromAccountBankCodeValue":"<mba:out value="${account.bankCode}" />",
				"fromAccountBranchCodeValue":"<mba:out value="${account.branchCode}" />",
				"fromAccountCurrencyCodeValue":"<mba:out value="${account.currencyCode}" />",
				"fromAccountNickNameValue":"<mba:out value="${account.accountNickName}" />",
				"accountBalance": "<mba:out value="${cfn:replace(account.accountBalance,'|',' ')}"/>",
				"subAccountTypeDesc": "<mba:out value="${account.subAccountTypeToDescription}"/>",
				"value":"<mba:out value="${account.accountNumber}" />|<mba:out value="${account.accountType}" />|<mba:out value="${account.bankCode}" />|
				<mba:out value="${account.branchCode}" />|<mba:out value="${account.currencyCode}" />|<mba:out value="${account.accountNickName}" />",
				"fromAccountIndex":"<mba:out value="${position.index}" />"
				},
			</mba:otherwise>
			</mba:choose>
			</mba:forEach>
],
		
									
					<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
					<mba:if test="${ACCIDX_From eq RowCount.index + 1}">
					"accountBalance":"<mba:out value="${AccDetails.accountBalance}"/>",
					</mba:if>	
					<mba:if test="${ACCIDX_From eq 0}">
					"accountBalance":"<mba:out value="${AccDetails.accountBalance}"/>",
					</mba:if>						
					</mba:forEach>					
					
	"currencyList":[
						<mba:forEach items="${ValueObject3}" var="cocd" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
						{
								"currencyDesc":"<mba:out value="${cocd.description}" />",
								
								"currencyCode":"<mba:out value="${cocd.code}" />"
						}
						</mba:when>
						<mba:otherwise>
						{
								"currencyDesc":"<mba:out value="${cocd.description}" />",
								
								"currencyCode":"<mba:out value="${cocd.code}" />"
						},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
						],
					

	
	"billerNickName":"<mba:out name="BILLER_NICK_NAME" object="cache" />",
						
	<mba:set var="BilAmt" value="${BilAmtRq}"></mba:set>
	"billerAmount":"${cfn:split(BilAmt, ' ')[0]}",
	
	"billerCurrency":"<mba:out name="BilAmtRqCur" object="cache"/>",
					
	"dueDate":"<mba:out name="DUE_DATE" object="cache" />",
						
			
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
	}