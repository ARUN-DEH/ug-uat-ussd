<%@ include file="CommonInclude.jsp"%>
{ 
				"accountsList" : [
<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
{
		"accountNumber": "<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
		"accountNickName": "<mba:out value="${accounts.accountNickName}"/>",
		"accountType": "<mba:out value="${accounts.accountType}"/>",
		"accountBalance": "<mba:out value="${fn:replace(accounts.accountBalance,'|',' ')}"/>",
		"subAccountTypeDesc": "<mba:out value="${accounts.subAccountTypeToDescription}"/>",
		"accountIndex": "<mba:out value="${position.index}"/>"
}${!position.last ? ',' : ''}
</mba:forEach>
],	
"PaymentType" : [
        <mba:forEach items="${PaymentType}" var="idType" varStatus="idTypePosition">
         {
             "PaymentTypeDesc": "<mba:out value="${idType.description}" />",
             "PaymentTypeCode": "<mba:out value="${idType.code}" />"
         }${!idTypePosition.last ? ',' : ''}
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
	
		
    	
"FrequencyType" : [
        <mba:forEach items="${FequencyType}" var="fidType" varStatus="fidTypePosition">
         {
             "FrequencyTypeDesc": "<mba:out value="${fidType.description}" />",
             "FrequencyTypeCode": "<mba:out value="${fidType.code}" />"
         }${!fidTypePosition.last ? ',' : ''}
          </mba:forEach>
    	],			
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
