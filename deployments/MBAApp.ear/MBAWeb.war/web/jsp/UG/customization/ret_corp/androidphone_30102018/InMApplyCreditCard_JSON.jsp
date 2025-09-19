<%@ include file="CommonInclude.jsp" %>
{

     "nameSize":"<mba:out name="NAME_SIZE" object="cache" />",
	 "userName":"<mba:out name="USER_NAME" object="cache" />",
	 "mobilenumber":"<mba:out value="${MOBNUM}"/>",
	 
	 "EmailID":"<mba:out value="${EMAIL_ID}"/>",
    "FirstName":"<mba:out value="${FIRST_NAME}"/>",
    "LastName":"<mba:out value="${LAST_NAME}"/>",
  
	
	
"cardTypeList" : [
        <mba:forEach items="${CCT}" var="idType" varStatus="idTypePosition">
         {
             "cardType": "<mba:out value="${idType.description}" />",
             "cardTypeDescriptionCode": "<mba:out value="${idType.code}" />"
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
	
	
           "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
           "mbParam":"<mba:mbparam/>"
	
	
}