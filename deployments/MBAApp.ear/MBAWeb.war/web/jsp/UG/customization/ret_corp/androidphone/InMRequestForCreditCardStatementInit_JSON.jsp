<%@ include file="CommonInclude.jsp"%>
{ 
		
"creditCardList" : [
		<mba:forEach items="${creditCardlist}" var="variable" varStatus="position">
			<mba:choose>
			<mba:when test='${position.last}'>
			{
				"index":"<mba:out value="${position.index}"  />",
				"creditcardNumber":"<mba:out value="${variable}" />"
			}
			</mba:when>
			<mba:otherwise>
			{					
		       	"index":"<mba:out value="${position.index}"  />",
				"creditcardNumber":"<mba:out value="${variable}"  />"			       	
	       	},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],
    	"branchList" : [
	<mba:forEach items="${ValueObject7}" var="branchVariable"   varStatus="branchPosition">
			{
				"index":"<mba:out value="${branchPosition.index}"  />",
				<mba:choose>
					<mba:when test="${not empty BRANCH_NAME && branchVariable.branchId  eq BRANCH_NAME}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"content":"<mba:out value="${branchVariable.branchName}"/>"
			}${branchPosition.last?'':',' }
		</mba:forEach>

			],
"idProof" : [
        <mba:forEach items="${ID_PROOF_COCD}" var="idType" varStatus="idTypePosition">
         {
             "content": "<mba:out value="${idType.description}" />",
             "value": "<mba:out value="${idType.code}" />"
         }${!idTypePosition.last ? ',' : ''}
          </mba:forEach>
    	],	
    	
    	"Statementtypelist" : [
        <mba:forEach items="${SMNT_TYPE}" var="idType" varStatus="idTypePosition">
         {
             "content": "<mba:out value="${idType.description}" />",
             "value": "<mba:out value="${idType.code}" />"
         }${!idTypePosition.last ? ',' : ''}
          </mba:forEach>
    	],	
    	
    			
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
