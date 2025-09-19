<%@ include file="CommonInclude.jsp" %>
{
      "successMessage":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
      
       "depositAccount":"<mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/>",
        "renewalDisplay":"<mba:out name="RENEWAL_DISPLAY" object="cache" />",
				
	<mba:set var="redeem" value="${Redeem_Account}"></mba:set>   
    <mba:set var="dummyVal" value="NULL"></mba:set>
	
		<c:if test="${not empty (redeem)}">
		
		 "redeemAccount":"<mba:out name="Redeem_Account" object="cache" entity="ACCOUNTID"/>",
		"transferTo":"Account",
	    </c:if>
	    <c:if test="${redeem == dummyVal}">
	    </c:if>
					
		 "durationMonths":"<mba:out name="DURATION_MONTHS" object="cache" />",
		 "durationDays":" <mba:out name="DURATION_DAYS" object="cache" />",
	     "instructionType":" <mba:out name="INSTRUCTION_TYPE" object="cache" />",
	     "inOutFlow":"<mba:out name="INOUTFLOW_DISPLAY" object="cache" />",
				
	
	
    <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_ONLINE']}" />
    <c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_OFFLINE']}" />
	
  
			
      
	  "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	  "mbParam":"<mba:mbparam/>"
}