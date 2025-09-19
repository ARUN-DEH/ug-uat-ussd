<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<%@ include file="CommonInclude.jsp" %>
{
	
		
	
		"pcList": [
		 <mba:choose>
				<mba:when test="${empty(PREPAID_CARDS)}">
				</mba:when>
				<mba:otherwise>
				    <mba:forEach items="${PREPAID_CARDS}" var="pcSummary" varStatus="pcPosition">
				      {
				        "InMPrepaidCardNo":"<mba:out value="${pcSummary.cardNo}" />",
				        "encodedCardNo":"<mba:out value="${pcSummary.encodedCardNo}" />",
	                    "currency":"<mba:out value="${pcSummary.cpCurrency}" />",
	                    "availableCashLimit1":"<mba:out value="${pcSummary.cpCurrency}" /> <mba:out value="${pcSummary.cardLimit}" />",
	                    "availableCashLimit":"<mba:out value="${pcSummary.cpCurrency}" />|<mba:out value="${pcSummary.cardLimit}" />",
	                    "expiryDate":"<mba:out value="${pcSummary.expiryDate}" />",
	                    "accountNickName":"<mba:out value="${pcSummary.cardHolder}" />",
	                    "cardStatus":"${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'PCS',pcSummary.cardStatus)}",
	                    "index":"${pcPosition.index}"
					   }${pcPosition.last?'':',' }
				      
				    </mba:forEach>
				</mba:otherwise>
		</mba:choose>
				
		],
		
	

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
	"mbParam":"<mba:mbparam/>"
}