<%@ include file="CommonInclude.jsp" %>
{
	
	<mba:set var="frmAct" value="${FROM_ACT}"/>
	<mba:set var="transfer" value="${SELECTED_SCH_TRANSFER}"/>
	"accountNo":"<mba:out value="${frmAct.accountNumber}" entity="ACCOUNTID"/>",
			

	<mba:set var="toAct" value="${TO_ACT}"/>

	"creditCardNo":"<mba:out value="${toAct.cardNo}" entity="CREDITCARDNO"/>",
				
	"totalAmount":"<mba:out value="${transfer.totalAmount}"/>",
	"currency":"<mba:out value="${transfer.transactionCurrency}"/>",
					
	"transactionDate":"<mba:out value="${transfer.transactionDate}"/>",
			
     <mba:set var="dummyStatus" value="CAN"></mba:set>
	
	
	"txnType":"<mba:out name="TXN_TYPE" object="cache" />",
	"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
