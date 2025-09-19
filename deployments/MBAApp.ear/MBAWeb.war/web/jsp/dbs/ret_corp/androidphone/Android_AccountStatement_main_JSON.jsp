<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{


"accountsList":[
						<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],	
						
						"statementfrequencyList":<mba:out name="statementfrequency" object="cache"/>,
	
						"dispatchMode":<mba:out name="dispatchmode" object="cache"/>,
						
						"address":"Please Note: Will be mailed to your communication address",
			
						"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",

						"mbParam":"<mba:mbparam/>"
}
	