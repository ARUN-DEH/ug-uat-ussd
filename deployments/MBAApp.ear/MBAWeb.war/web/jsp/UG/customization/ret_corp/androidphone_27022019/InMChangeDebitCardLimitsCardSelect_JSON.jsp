<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"accountNumber":"<mba:out name="account_input2" object="cache"  entity="ACCOUNTID"/>",
	
	"debitCardList" : [
		<mba:forEach items="${debitcardlist}" var="variable" varStatus="position">
			<mba:choose>
			<mba:when test='${position.last}'>
			{
				"debitCardIndex":"<mba:out value="${position.index}"  />",
				"debitCardNumber":"<mba:out value="${variable}"   entity="CARDNUMBER_ARRAY"/>",
			    "nameOnCard":"${debitcardlistdetails[position.index].CARDNAMEARRAY}",
                "status":"${debitcardlistdetails[position.index].CARDSTATUSARRAY}",
                "ExpiryDate":"${debitcardlistdetails[position.index].EXPIRYDATEARRAY}",
                "issueDate":"${debitcardlistdetails[position.index].ISSUEDATEARRAY}"
			}
			</mba:when>
			<mba:otherwise>
			{					
		       	"debitCardIndex":"<mba:out value="${position.index}"  />",
				"debitCardNumber":"<mba:out value="${variable}"   entity="CARDNUMBER_ARRAY"/>",
				 "nameOnCard":"${debitcardlistdetails[position.index].CARDNAMEARRAY}",
                "status":"${debitcardlistdetails[position.index].CARDSTATUSARRAY}",
                "ExpiryDate":"${debitcardlistdetails[position.index].EXPIRYDATEARRAY}",
                "issueDate":"${debitcardlistdetails[position.index].ISSUEDATEARRAY}"				       	
	       	},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],
		
		
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}