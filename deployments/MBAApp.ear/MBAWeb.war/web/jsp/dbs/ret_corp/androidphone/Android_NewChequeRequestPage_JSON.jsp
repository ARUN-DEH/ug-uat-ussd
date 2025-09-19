<%@ include file="CommonInclude.jsp" %>	
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

 "fromAccountNo":[							
							<mba:forEach items="${FROM_ACCOUNTS_NEW_CHEQ}" var="accounts" varStatus="position">
			{
			                "accountID":"<mba:out value="${accounts.accountId}" entity="ACCOUNTID"/>|<mba:out value="${accounts.accountNickName}" />",
							"accountValue":"<mba:out value="${accounts.accountId}" />|<mba:out value="${accounts.accountType}" />|<mba:out value="${accounts.currencyCode}" />
							<mba:choose>
							<mba:when test="${accounts.bankCode ne null && accounts.bankCode ne ''}">
							|<mba:out value="${accounts.bankCode}" />
							</mba:when>
							
							<mba:when test="${accounts.branchCode ne null && accounts.branchCode ne ''}">
							|<mba:out value="${accounts.branchCode}" />
							</mba:when>
							</mba:choose>
							|<mba:out value="${accounts.accountBalance}" />|<mba:out value="${accounts.branchId}" />"
			
			}
		       <mba:if test='${!position.last}'>
                ,
			   </mba:if>
			   </mba:forEach>
			   ],

"noOfChequeLeaves":<mba:out name="NO_OF_CHEQ_NEW_CHEQ" object="cache"/>,
"chargeAccount":[							
							<mba:forEach items="${FROM_ACCOUNTS_NEW_CHEQ}" var="accounts" varStatus="position">
			{
			                "accountID":"<mba:out value="${accounts.accountId}" entity="ACCOUNTID"/>|<mba:out value="${accounts.accountNickName}" />",
							"accountValue":"<mba:out value="${accounts.accountId}" />|<mba:out value="${accounts.accountType}" />|<mba:out value="${accounts.currencyCode}" />
							<mba:choose>
							<mba:when test="${accounts.bankCode ne null && accounts.bankCode ne ''}">
							|<mba:out value="${accounts.bankCode}" />
							</mba:when>
							
							<mba:when test="${accounts.branchCode ne null && accounts.branchCode ne ''}">
							|<mba:out value="${accounts.branchCode}" />
							</mba:when>
							</mba:choose>
							|<mba:out value="${accounts.accountBalance}" />|<mba:out value="${accounts.branchId}" />"
			
			}
		       <mba:if test='${!position.last}'>
                ,
			   </mba:if>
			   </mba:forEach>
			   ],
"country":<mba:out name="COUNTRY" object="cache"/>,    			
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}