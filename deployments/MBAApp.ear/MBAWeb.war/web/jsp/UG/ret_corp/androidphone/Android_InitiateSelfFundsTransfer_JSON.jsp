<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"fromAccountList" : [
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
			{
				"accountNumber": "<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
				"accountNumberPlain": "<mba:out value="${accounts.accountNumber}"/>",
				"accountNickName": "<mba:out value="${accounts.accountNickName}"/>",				
				"accountIndex": "<mba:out value="${position.index}"/>",
				"accountBalance": "<mba:out value="${cfn:split(accounts.accountBalance,'|')[1]}"/>",
				"currency": "<mba:out value="${cfn:split(accounts.accountBalance,'|')[0]}"/>",
				"pcType": "<mba:out value="${accounts.productCategory}"/>"
			}${!position.last ? ',' : ''}
			</mba:forEach>
	],
	
	"toAccountList" : [
			<mba:forEach items="${FILTERCCACCOUNTS}" var="accounts" varStatus="position">
			{ 
			   
				"accountNumber": "<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" />",
				"accountNickName": "<mba:out value="${accounts.accountNickName}"/>",
				"accountIndex": "<mba:out value="${position.index}"/>",
				"accountBalance": "<mba:out value="${cfn:split(accounts.accountBalance,'|')[1]}"/>",
				"currency": "<mba:out value="${cfn:split(accounts.accountBalance,'|')[0]}"/>",
				"productCategory":"<mba:out value="${accounts.accountType}"/>"
			}${!position.last ? ',' : ''}
			</mba:forEach>
	],

	"currencyList": [
			<mba:forEach items="${ValueObject2}" var="cocd" varStatus="position">
			{
				"currencyDesc": "<mba:out value="${cocd.description}"/>",
				"currencyCode": "<mba:out value="${cocd.code}"/>"
			}${!position.last ? ',' : ''}
			</mba:forEach>
			
	],
	
	"frequencyList" : [
				<mba:forEach items="${ValueObject4}" var="cocd" varStatus="position">			
				{
					"frequencyTypeDesc": "<mba:out value="${cocd.description}" />",
					"frequencyTypeCode": "<mba:out value="${cocd.code}" />"
				}${!position.last ? ',' : ''}
				</mba:forEach>
				],
	
	"sessKey": "<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam": "<mba:mbparam/>"
}