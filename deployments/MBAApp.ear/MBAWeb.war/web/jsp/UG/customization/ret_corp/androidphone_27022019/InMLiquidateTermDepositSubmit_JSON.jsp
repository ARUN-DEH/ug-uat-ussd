<%@ include file="CommonInclude.jsp" %>

{
	  "fixedDepositBreakSuccessResponse":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	  
	   "depositAccount":"<mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/>",
	    "amount":"<mba:out name="AMOUNT" object="cache" />",
	    "date":"<mba:out name="DATE" object="cache" />",
	     "transferType":"<mba:out name="TRANSFER_TYPE" object="cache" />",
	     "accountNickName": "<mba:out value="${ACCOUNT_NICKNAME}"/>", 
	     <c:set var="Transfermode"  value="${requestScope['UI_CACHE_MANAGER'].cache['TRANSFERTYPE']}" />
	     
	     
	    <c:if test="${Transfermode=='account'}">
     	"INITOR_ID":"<mba:out name="INITOR_ID" object="cache" entity="ACCOUNTID"/>",
     	 "accountNickName": "<mba:out value="${ACCOUNT_NICKNAME_INITOR}"/>", 
     	</c:if>
     	
	  
	  "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	  "mbParam":"<mba:mbparam/>"

}