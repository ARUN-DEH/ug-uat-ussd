<%@ include file="CommonInclude.jsp"%>
{
	
"InMPrepaidCardList":[
						<mba:forEach items="${ValueObject4}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "InMPrepaidCardNumber":"<mba:out value="${accounts.cardNo}" />",
			          
			            "InMPrepaidCardIndex":"<mba:out value="${position.index}"/>"
			}
						</mba:when>
						<mba:otherwise>
			{
			            "InMPrepaidCardNumber":"<mba:out value="${accounts.cardNo}" />",
			          
			            "InMPrepaidCardIndex":"<mba:out value="${position.index}"/>"
						
			},		
						</mba:otherwise>
						</mba:choose>
			             </mba:forEach>
						 ],
						 
						 
						 "IdProof" : [
        <mba:forEach items="${ID_PROOF_COCD}" var="idProof" varStatus="idProofPosition">
         {
             "content": "<mba:out value="${idProof.description}" />",
             "value": "<mba:out value="${idProof.code}" />"
         }${!idProofPosition.last ? ',' : ''}
          </mba:forEach>
    	],
		
		
		"collectionMode":[{"content":"Yes","value":"0"},{"content":"No","value":"1"}],
		
		
		"branch" : [
	<mba:forEach items="${ValueObject7}" var="branchVariable"   varStatus="branchPosition">
			{
				"branchIndex":"<mba:out value="${branchPosition.index}"  />",
				<mba:choose>
					<mba:when test="${not empty BRANCH_NAME && branchVariable.branchId  eq BRANCH_NAME}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"branchDescription":"<mba:out value="${branchVariable.branchName}"/>"
			}${branchPosition.last?'':',' }
		</mba:forEach>

			],
	
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}