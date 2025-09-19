<%@ include file="CommonInclude.jsp" %>
{

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>

			
"currency":[	
					<mba:forEach items="${ValueObject5}" var="currency" varStatus="position">
					    {
					        "currencyDescription":"<mba:out value="${currency.description}" />",
					        "currency":"<mba:out value="${currency.code}"/>"
					    }${!position.last ? ',' : ''}
					</mba:forEach>
				],
						
"accountDetails":[
			        <mba:forEach items="${ValueObject1}" var="accounts"  varStatus="rowCount">
				    	{
					       "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						   "accountNumberValue":"<mba:out value="${accounts.accountNumber}"/>"
					    }${!rowCount.last ? ',' : ''}
					</mba:forEach>
				],
							
    "DisbursementMode":[
      {
      "Content": "Account",
      "Value": "Credit to Account"
      },
      {
      "Content":"Cheque",
     "Value": "By Cheque"}
      ],	
      
      
       "PrincipalPaymentMode":[
      {
      "Content": "Account",
      "Value": "Debit to Account"
      },
      {
      "Content":"Cheque",
     "Value": "By Cheque"}
      ],	
      
      
         "InterestPaymentMode":[
    
       {
      "Content": "Account",
      "Value": "Debit to Account"
      },
      {
      "Content":"Cheque",
      "Value": "By Cheque"}
      ],
					
    "interestRateValue":"	<mba:out name="INTEREST_RATE_VALUE" object="cache" />",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"

}