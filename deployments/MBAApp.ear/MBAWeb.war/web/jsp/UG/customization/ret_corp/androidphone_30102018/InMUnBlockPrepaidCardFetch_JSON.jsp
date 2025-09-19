<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"accountNumber":"<mba:out name="ACCOUNTID" object="cache"  entity="ACCOUNTID"/>",
	
	"prepaidCardList" : [
		<mba:forEach items="${prepaidcardlist}" var="variable" varStatus="position">
			<mba:choose>
			<mba:when test='${position.last}'>
			{
				"prepaidCardIndex":"<mba:out value="${position.index}"  />",
				"prepaidCardNumber":"<mba:out value="${variable}"   entity="CARDNUMBER_ARRAY"/>",
			    "nameOnCard":"${prepaidcardlistdetails[position.index].CARDNAME_ARRAY}",
                "status":"${prepaidcardlistdetails[position.index].CARDSTATUSARRAY}",
                "ExpiryDate":"${prepaidcardlistdetails[position.index].EXPIRYDATE_ARRAY}",
                "issueDate":"${prepaidcardlistdetails[position.index].ISSUEDATE_ARRAY}"
			}
			</mba:when>
			<mba:otherwise>
			{					
		       	"prepaidCardIndex":"<mba:out value="${position.index}"  />",
				"prepaidCardNumber":"<mba:out value="${variable}"   entity="CARDNUMBER_ARRAY"/>",
				 "nameOnCard":"${prepaidcardlistdetails[position.index].CARDNAME_ARRAY}",
                "status":"${prepaidcardlistdetails[position.index].CARDSTATUSARRAY}",
                "ExpiryDate":"${prepaidcardlistdetails[position.index].EXPIRYDATE_ARRAY}",
                "issueDate":"${prepaidcardlistdetails[position.index].ISSUEDATE_ARRAY}"				       	
	       	},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],
		
		
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}