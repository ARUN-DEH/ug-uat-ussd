
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>


<mba:set var="index" value="${CREDIT_ACCOUNT}"/>

{

"creditCardNo":"<mba:out name="CREDIT_CARD_NO" object="cache" entity="CREDITCARDNO"/>",
<mba:set var="noOfrecs" value="${fn:length(ValueObject6)}"></mba:set>
"noOfRecs":"<mba:out value ="${noOfrecs}"/>",
"ccTxnDetailsList":[  
      <mba:forEach items="${ValueObject6}" var="ccTxnDetails" varStatus="loop">

      <mba:choose>
      
      <mba:when test='${loop.last}'>
 {
				"txnDate":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"valueDate":"<mba:out value="${ccTxnDetails.valueDate}"/>",
				"date":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"dateTime":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"txnNo":"<mba:out value="${ccTxnDetails.txnNo}"/>",
				"referenceID":"<mba:out value="${ccTxnDetails.txnNo}"/>",
				"amountType":"<mba:out value="${ccTxnDetails.txnTypeDesc}"/>",
				"txnTypeDesc":"<mba:out name="CREDIT_CARD_TYPE_DESCRIPTION" object="cache"/>",
				"txnTypeDescCode":"<mba:out value="${ccTxnDetails.txnTypeDesc}"/>",
                "remarks":"<mba:out value="${ccTxnDetails.txnRemarks}"/>",
				"originalAmt":"<mba:out value="${ccTxnDetails.originalAmt}"/>",
				"amount":"<mba:out value="${ccTxnDetails.originalAmt}"/>",
				"billingAmount":"<mba:out value="${ccTxnDetails.billingAmount}"/>",
				"index":"<mba:out value="${loop.index}"/>"
							
     }
	</mba:when>

<mba:otherwise>
 {
				"txnDate":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"valueDate":"<mba:out value="${ccTxnDetails.valueDate}"/>",
				"date":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"dateTime":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"txnNo":"<mba:out value="${ccTxnDetails.txnNo}"/>",
				"referenceID":"<mba:out value="${ccTxnDetails.txnNo}"/>",
				"amountType":"<mba:out value="${ccTxnDetails.txnTypeDesc}"/>",
				"txnTypeDesc":"<mba:out name="CREDIT_CARD_TYPE_DESCRIPTION" object="cache"/>",
				"txnTypeDescCode":"<mba:out value="${ccTxnDetails.txnTypeDesc}"/>",
                "remarks":"<mba:out value="${ccTxnDetails.txnRemarks}"/>",
				"originalAmt":"<mba:out value="${ccTxnDetails.originalAmt}"/>",
				"amount":"<mba:out value="${ccTxnDetails.originalAmt}"/>",
				"billingAmount":"<mba:out value="${ccTxnDetails.billingAmount}"/>",
				"index":"<mba:out value="${loop.index}"/>"
							
     },

</mba:otherwise>
	
	</mba:choose>
  </mba:forEach>
  ],
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}