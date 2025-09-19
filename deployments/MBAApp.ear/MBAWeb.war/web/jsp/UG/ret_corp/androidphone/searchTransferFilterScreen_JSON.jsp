<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
 	
"fromAccount":[
    	<mba:forEach items="${ValueObject1}" var="accounts" varStatus="loop">
   			 {
       						"accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
							"accountNickName": "<mba:out value="${accounts.accountNickName}" />",
				       		"accountBalance": "<mba:out value="${cfn:replace(accounts.accountBalance,'|',' ')}"/>",
				       		"subAccountTypeDesc": "<mba:out value="${accounts.subAccountTypeToDescription}"/>",
				       		"currency": "<mba:out value="${accounts.currencyCode}"/>",
							"index":"${loop.index}"
			}${loop.last?'':','}
    </mba:forEach>
],  	
				
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}		
