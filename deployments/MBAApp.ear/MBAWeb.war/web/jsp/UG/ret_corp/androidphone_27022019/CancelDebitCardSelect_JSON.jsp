<%@ include file="CommonInclude.jsp"%>

{

"accountNumber":"<mba:out value="${ValueObject1[account_input2].accountNumber}" entity="ACCOUNTID" />",

"debitCardList": [	
<mba:forEach items="${ValueObject3}" var="variable" varStatus="position">		
	<mba:choose>					
		<mba:when test='${position.last}'>
			{			
				"debitCardNumber":"<mba:out value="${variable}" entity="DEBITCARDNO"/>",
				"debitCardIndex":"${position.index}",
				"nameOnCard":"${ValueObject4[position.index].CARDNAME}",
                "status":"${ValueObject4[position.index].CARDSTATUS}"
			}
		</mba:when>
		<mba:otherwise>
			{			
				"debitCardNumber":"<mba:out value="${variable}" entity="DEBITCARDNO"/>",
				"debitCardIndex":"${position.index}",
				"nameOnCard":"${ValueObject4[position.index].CARDNAME}",
                "status":"${ValueObject4[position.index].CARDSTATUS}"
			},
		</mba:otherwise>
	</mba:choose>
</mba:forEach>

],


"reason": [	

<mba:forEach items="${RCDC}" var="variable" varStatus="position">		
	<mba:choose>					
		<mba:when test='${position.last}'>
			{			
				"reasonDescription":"<mba:out value="${variable.description}" />",
				"reasonIndex":"${position.index}"
			}
		</mba:when>
		<mba:otherwise>
			{			
				"reasonDescription":"<mba:out value="${variable.description}" />",
				"reasonIndex":"${position.index}"
			},
		</mba:otherwise>
	</mba:choose>
</mba:forEach>
],


       "address1":"<mba:out name="ADDRESS1" object="cache" />",
	"address2":"<mba:out name="ADDRESS2" object="cache" />",
	"address3":"<mba:out name="ADDRESS3" object="cache" />",
   	"city":"<mba:out name="CITY" object="cache" />",
    	"state":"<mba:out name="STATE" object="cache" />",
	"country":"<mba:out name="COUNTRY" object="cache" />",
	
				
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"

	
}

		

