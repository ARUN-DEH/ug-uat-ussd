<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"accountNumber":"<mba:out name="ACCOUNTID" object="cache"  entity="ACCOUNTID"/>",
	
	"debitCardList" : [
		<mba:forEach items="${ValueObject3}" var="variable" varStatus="position">
			<mba:choose>
			<mba:when test='${position.last}'>
			{
				"debitCardIndex":"<mba:out value="${position.index}"  />",
				"debitCardNumber":"<mba:out value="${variable}"   entity="DEBITCARDNO"/>",
			    "nameOnCard":"${ValueObject4[position.index].CARDNAME}",
                "status":"${ValueObject4[position.index].CARDSTATUS}"
			}
			</mba:when>
			<mba:otherwise>
			{					
		       	"debitCardIndex":"<mba:out value="${position.index}"  />",
				"debitCardNumber":"<mba:out value="${variable}"   entity="DEBITCARDNO"/>",
				 "nameOnCard":"${ValueObject4[position.index].CARDNAME}",
                "status":"${ValueObject4[position.index].CARDSTATUS}"				       	
	       	},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],
		
		
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}