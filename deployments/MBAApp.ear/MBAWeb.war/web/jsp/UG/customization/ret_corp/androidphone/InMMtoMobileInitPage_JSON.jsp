<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

				"currencyList":[
<mba:forEach items="${ValueObject6}" var="cocd" varStatus="position">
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
				
				"fromAccountList" : [

<mba:forEach items="${ACCOUNTS}" var="accounts" varStatus="position">
				{
						"accountNumber": "<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" />",
						"accountNickName": "<mba:out value="${accounts.accountNickName}" />",
				       		"accountIndex": "<mba:out value="${position.index}" />",
				       		"accountBalance": "<mba:out value="${cfn:split(accounts.accountBalance,'|')[1]}" />",
				       		"currency": "<mba:out value="${cfn:split(accounts.accountBalance,'|')[0]}"/>"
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





"transactionTypes" : [
	
<mba:forEach items="${SERVICE_PROVIDER_LIST}" var="cocd" varStatus="position">
			{
					    "beneficiaryNickname": "<mba:out value="${cocd.description}" />",
			        	"beneficiaryIndex": "<mba:out value="${cocd.code}" />",
			        	"index":"<mba:out value="${position.index}"/>"
			
						
				
			}${!position.last ? ',' : ''}
</mba:forEach>

],
"payBillTransactionTypes" : [
	
<mba:forEach items="${PAY_BILL_TXN_TYPES}" var="cocd" varStatus="position">
			{
					    "txnTypeName": "<mba:out value="${cocd.description}" />",
			        	"txnTypeIndex": "<mba:out value="${cocd.code}" />"
			
						
				
			}${!position.last ? ',' : ''}
</mba:forEach>

],
	
			
				  "sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
                  "mbParam": "<mba:mbparam />"
}