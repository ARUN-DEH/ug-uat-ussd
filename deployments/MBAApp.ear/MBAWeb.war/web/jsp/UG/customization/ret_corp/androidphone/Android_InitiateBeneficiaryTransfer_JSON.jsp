<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

"fromAccountList" : [

<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				{
						"accountNumber": "<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" />",
						"accountNickName": "<mba:out value="${accounts.accountNickName}" />",
						"productCategory": "<mba:out value="${accounts.productCategory}" />",
				       		"accountIndex": "<mba:out value="${position.index}" />",
				       		"accountBalance": "<mba:out value="${cfn:split(accounts.accountBalance,'|')[1]}" />",
				       		"currency": "<mba:out value="${cfn:split(accounts.accountBalance,'|')[0]}"/>"
				}${!position.last ? ',' : ''}
</mba:forEach>

], 

"beneficiaryList" : [

<mba:if test="${ValueObject10 eq 'FALSE'}">

<mba:forEach items="${ValueObject2}" var="beneficiaries" varStatus="position">
			{
						"accountNickName": "<mba:out value="${beneficiaries.beneficiaryNickName}" />",
						"accountName":"<mba:out value="${beneficiaries.beneficiaryName}"/>",
						"accountNumber":"<mba:out value="${beneficiaries.beneficiaryNickName}||${beneficiaries.beneficiaryAccountNumber}" entity="PAYEE"/>",
						"unmaskedAccountNumber":"<mba:out value="${beneficiaries.beneficiaryAccountNumber}"/>",
						"currency":"<mba:out value="${beneficiaries.beneficiaryAccountCurrency}"/>",
						"accountIndex": "<mba:out value="${position.index}"/>",
						"type":"<mba:out value="${beneficiaries.bankType}" />"
			}${!position.last ? ',' : ''}
</mba:forEach>

</mba:if>

],

			
"currencyList" : [

<mba:forEach items="${ValueObject3}" var="cocd" varStatus="position">
			{
									
				"currencyDesc": "<mba:out value="${cocd.description}" />",
				"currencyCode": "<mba:out value="${cocd.code}" />"
			}${!position.last ? ',' : ''}
</mba:forEach>

],

	"networkType" : [
	
<mba:forEach items="${ValueObject4}" var="cocd" varStatus="position">
			{					
					"networkTypeDesc": "<mba:out value="${cocd.description}" />",
					"networkTypeCode": "<mba:out value="${cocd.code}" />"
			}${!position.last ? ',' : ''}
</mba:forEach>
],	
						
	"frequencyList" : [
	
<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
			{					
				"frequencyTypeDesc": "<mba:out value="${cocd.description}" />",
				"frequencyTypeCode": "<mba:out value="${cocd.code}" />"
			}${!position.last ? ',' : ''}
</mba:forEach>
],
"transactionPurposeList" : [
	
<mba:forEach items="${transactionPurpose}" var="cocd" varStatus="position">
			{
			
		
					    "transactionPurposeDesc": "<mba:out value="${cocd.description}" />",
			        	"transactionPurposeCode": "<mba:out value="${cocd.code}" />"
			
						
				
			}${!position.last ? ',' : ''}
</mba:forEach>

],	

"commissionChargeValue" : [


				{
					"commissionChargeDescription": "Debit my account for all the charges",
					"index": "O"
				},

					{
					"commissionChargeDescription": "Debit my account for your charges and beneficiary for correspondent charges",
					"index": "S"
				},
					{
					"commissionChargeDescription": "Their",
					"index": "B"
				}
],

						
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
		}