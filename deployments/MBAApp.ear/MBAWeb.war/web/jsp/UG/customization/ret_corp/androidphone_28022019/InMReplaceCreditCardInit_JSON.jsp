<%@ include file="CommonInclude.jsp" %>
{
				
			
"creditCardList":[
						<mba:forEach items="${ValueObject4}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "creditcardNumber":"<mba:out value="${accounts.cardNo}" entity="CREDITCARDNO"/>",
			          
			            "index":"<mba:out value="${position.index}"/>"
			}
						</mba:when>
						<mba:otherwise>
			{
			            "creditcardNumber":"<mba:out value="${accounts.cardNo}" entity="CREDITCARDNO"/>",
			          
			            "index":"<mba:out value="${position.index}"/>"
						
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
"idTypeList" : [
        <mba:forEach items="${ID_PROOF_COCD}" var="idType" varStatus="idTypePosition">
         {
             "idTypeListDesc": "<mba:out value="${idType.description}" />",
             "idTypeListCode": "<mba:out value="${idType.code}" />"
         }${!idTypePosition.last ? ',' : ''}
          </mba:forEach>
    	],			
					
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}								