<%@ include file="CommonInclude.jsp"%>
{ 
      
	   "fromAccountList":[
						<mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"accountIndex":"<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"accountIndex":"<mba:out value="${position.index}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],
	"cardtypelist" :  [
	<mba:forEach items="${CARD_TYPE_LIST}" var="draftTypeVariable" varStatus="draftTypePosition">
			{
				"cardtypedesc":"<mba:out value="${draftTypeVariable.description}"  />",
				"index":"<mba:out value="${draftTypeVariable.code}" />"
			}${draftTypePosition.last?'':',' }
		</mba:forEach>
			] ,
	"paymentType" : [
        <mba:forEach items="${PAYMENT_LIST}" var="frequencyList" varStatus="frequencyListPosition">
         {
             "paymentTypeDesc": "<mba:out value="${frequencyList.description}" />",
             "paymentTypeCode": "<mba:out value="${frequencyList.code}" />"
         }${!frequencyListPosition.last ? ',' : ''}
          </mba:forEach>
    	],
	
	"frequencyList" : [
        <mba:forEach items="${FREQUENCY_LIST}" var="frequencyList" varStatus="frequencyListPosition">
         {
             "frequencyTypeDesc": "<mba:out value="${frequencyList.description}" />",
             "frequencyTypeCode": "<mba:out value="${frequencyList.code}" />"
         }${!frequencyListPosition.last ? ',' : ''}
          </mba:forEach>
    	],
    	
   
   "currencyList": [
<mba:forEach items="${ValueObject6}" var="cocd" varStatus="position">
	<mba:choose>
		<mba:when test='${position.last}'>
			{
			"currencyDesc":"<mba:out value="${cocd.description}" />",

				"currencyCode":"<mba:out value="${cocd.code}" />"
						}
		</mba:when>
		<mba:otherwise>
			{
				"currencyDesc":"<mba:out value="${cocd.description}" />",

				"currencyCode":"<mba:out value="${cocd.code}" />"
				},
			</mba:otherwise>
				</mba:choose>
		</mba:forEach>
	] ,
    	
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
