<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="delim" value="|" scope="request"></c:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
	{
	
	"TaxPayerName":"<mba:out name="TAXPAYNAME" object="cache"/>",
					
	"TaxPayerPin":"<mba:out name="TAXPAYPIN" object="cache"/>",
	
	"PaymentAdviceDate":"<mba:out name="PAYDATE" object="cache"/>",
	
	"TotalTaxAmount":"<mba:out name="TAXAMOUNT" object="cache"/>",
	"PayeeId":"<mba:out name="TAXPAYEEID" object="cache"/>",
	
	"TaxType":"<mba:out name="TAXCOMPONENT" object="cache"/>",
	"Amount":"<mba:out name="AMOUNTPERTAX" object="cache"/>",
	"TaxPeriod":"<mba:out name="TAXPERIOD" object="cache"/>",
	"TaxCode":"<mba:out name="TAXCODE" object="cache"/>",
	
	<c:set var="currency" value="${fn:split(TotalTaxAmount,'|')}"/>
	  <mba:cget var="curre" name="currency"/>
	  
	 

    "serviceProvider":"${fn:split(TAXAMOUNT,delim)[0]} ",
    
   
	
	 "PayeeIdre":"<mba:out name="CURID" object="cache"/>",
	"accountsList":[
						<mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>",
							"accountBalance": "<mba:out value="${accounts.accountBalance}"/>",
							"currency": "<mba:out value="${fn:split(accounts.accountBalance,' ')[1]}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>",
							"accountBalance": "<mba:out value="${accounts.accountBalance}"/>",
							"currency": "<mba:out value="${fn:split(accounts.accountBalance,' ')[1]}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],
			
			
			
			
			
				"iTaxPaymentList":[
						<mba:forEach items="${ITAX_PAYMENT_LIST}" var="iTaxPayment" varStatus="position">
							{
								"taxPeriod": "<mba:out value="${iTaxPayment.getTAXPERIODARRAY()}"/>",
								"taxComponent":"<mba:out value="${iTaxPayment.getTAXCOMPONENTARRAY()}"/>",
								"amountPerTax": "<mba:out value="${fn:split(iTaxPayment.getAMOUNTPERTAXARRAY(),'|')[1]}"/>",
								"taxCode": "<mba:out value="${iTaxPayment.getTAXCODEARRAY()}"/>",
								"amountPerTaxcurrency": "<mba:out value="${fn:split(iTaxPayment.getAMOUNTPERTAXARRAY(),'|')[0]}"/>",
								"index":"<mba:out value="${position.index}"/>"
							<mba:choose>
								<mba:when test='${position.last}'>
									}
								</mba:when>
								<mba:otherwise>
									},
							</mba:otherwise>
							</mba:choose>
						</mba:forEach>
				],
			
							

					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					
 					 "mbParam":"<mba:mbparam/>"
  
  }
	