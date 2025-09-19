<%@ include file="CommonInclude.jsp"%>
{ 
		"IdProof" : [
        <mba:forEach items="${ID_PROOF_COCD}" var="idProof" varStatus="idProofPosition">
         {
             "content": "<mba:out value="${idProof.description}" />",
             "value": "<mba:out value="${idProof.code}" />"
         }${!idProofPosition.last ? ',' : ''}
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
   	"chargeAccounts":[
						<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNo":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						 "mainAccountType": "<mba:out value="${accounts.mainAccountType}"/>",
							"index":"<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNo":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
							"mainAccountType": "<mba:out value="${accounts.mainAccountType}"/>",
							"index":"<mba:out value="${position.index}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],	
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}

    
    