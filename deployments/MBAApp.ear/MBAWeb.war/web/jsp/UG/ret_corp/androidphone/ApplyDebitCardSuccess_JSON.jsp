<%@ include file="CommonInclude.jsp"%>

{

"successMessage":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",	
<mba:choose>
<mba:set value="${sessionScope['NEWACCOUNTID']}" var="NEWACCOUNTID"></mba:set>
		<mba:when test="${ not empty NEWACCOUNTID }">
            
 				 "accountNumber":"<mba:out value="${NEWACCOUNTID}" entity="ACCOUNTID" />",
				"accountNickName": "",
			</mba:when>
	<mba:otherwise>
	
"accountNumber":"<mba:out name="ACCOUNTID" object="cache" entity="ACCOUNTID"/>",
"accountNickName": "<mba:out value="${ValueObject1[account_input2].accountNickName}"  />",	
</mba:otherwise>
</mba:choose>
"nameOnCard":"<mba:out name="name_on_card_input" object="cache" />",	
"cardType":"${CRTP[card_type_input].description}",	

  "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
  "mbParam":"<mba:mbparam/>"

}




