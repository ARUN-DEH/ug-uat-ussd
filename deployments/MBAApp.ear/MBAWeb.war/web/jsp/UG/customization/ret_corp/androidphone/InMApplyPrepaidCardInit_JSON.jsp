<%@ include file="CommonInclude.jsp"%>
{
	

	 "idTypeList" : [
        <mba:forEach items="${ID_PROOF_COCD}" var="idProof" varStatus="idProofPosition">
         {
             "idTypeListDesc": "<mba:out value="${idProof.description}" />",
             "idTypeListCode": "<mba:out value="${idProof.code}" />"
         }${!idProofPosition.last ? ',' : ''}
          </mba:forEach>
    	],
		
		
		"collectionMode":[{"content":"Yes","value":"0"},{"content":"No","value":"1"}],
		
		"cardTypeList" :  [
	<mba:forEach items="${CARD_TYPE_LIST}" var="draftTypeVariable" varStatus="draftTypePosition">
			{
				"cardType":"<mba:out value="${draftTypeVariable.description}"  />",
				"index":"<mba:out value="${draftTypeVariable.code}" />"
			}${draftTypePosition.last?'':',' }
		</mba:forEach>
			] ,
		
		"IdProof" : [
        <mba:forEach items="${ID_PROOF_COCD}" var="idProof" varStatus="idProofPosition">
         {
             "content": "<mba:out value="${idProof.description}" />",
             "Value": "<mba:out value="${idProof.code}" />"
         }${!idProofPosition.last ? ',' : ''}
          </mba:forEach>
    	],
		
		"branchList" : [
	<mba:forEach items="${ValueObject7}" var="branchVariable"   varStatus="branchPosition">
			{
				"index":"<mba:out value="${branchVariable.branchId}"  />",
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
			
	"nameSize":"<mba:out name="NAME_SIZE" object="cache" />",
	 "userName":"<mba:out name="USER_NAME" object="cache" />",
	 "mobilenumber":"${MOBILE_NUM}",
	 
	 "EmailID":"<mba:out value="${EMAIL_ID}"/>",
    "FirstName":"<mba:out value="${FIRST_NAME}"/>",
    "LastName":"<mba:out value="${LAST_NAME}"/>",
	
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}