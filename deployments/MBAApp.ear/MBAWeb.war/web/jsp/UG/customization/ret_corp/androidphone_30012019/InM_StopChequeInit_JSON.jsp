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
		"ReasonList" : [
        <mba:forEach items="${ValueObject2}" var="reasonType" varStatus="reasonPosition">
         {
             "reasonDesc": "<mba:out value="${reasonType.description}" />",
             "reasonCode": "<mba:out value="${reasonType.code}" />"
         }${!reasonPosition.last ? ',' : ''}
          </mba:forEach>
    	],
    	
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
