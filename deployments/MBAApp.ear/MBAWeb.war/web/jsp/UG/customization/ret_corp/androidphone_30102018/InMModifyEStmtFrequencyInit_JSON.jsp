<%@ include file="CommonInclude.jsp"%>
{ 
      
	   "accountsList":[
						<mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],
				"frequencyList" : [
        <mba:forEach items="${statementfrequency}" var="frequencyList" varStatus="frequencyListPosition">
         {
             "frequencyDesc": "<mba:out value="${frequencyList.description}" />",
             "frequencyCode": "<mba:out value="${frequencyList.code}" />"
         }${!frequencyListPosition.last ? ',' : ''}
          </mba:forEach>
    	],
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
