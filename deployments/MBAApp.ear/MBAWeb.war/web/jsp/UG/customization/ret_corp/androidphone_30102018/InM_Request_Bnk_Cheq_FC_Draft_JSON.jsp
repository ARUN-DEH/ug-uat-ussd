<%@ include file="CommonInclude.jsp"%>
{ 
		"DraftList" :  [
	<mba:forEach items="${DraftTypeCOCD}" var="draftTypeVariable" varStatus="draftTypePosition">
			{
				"Content":"<mba:out value="${draftTypeVariable.description}"  />",
				"value":"<mba:out value="${draftTypeVariable.code}" />"
			}${draftTypePosition.last?'':',' }
		</mba:forEach>
			] ,
			 "accountsList":[
						<mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						 
						
							"index":"<mba:out value="${position.index}"/>",
							"accountBalance": "<mba:out value="${accounts.accountBalance}"/>",
							
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>",
							"accountBalance": "<mba:out value="${accounts.accountBalance}"/>",
				},
						</mba:otherwise>
						</mba:choose>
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
        <mba:forEach items="${IdProofCOCD}" var="idType" varStatus="idTypePosition">
         {
             "idTypeListDesc": "<mba:out value="${idType.description}" />",
             "idTypeListCode": "<mba:out value="${idType.code}" />"
         }${!idTypePosition.last ? ',' : ''}
          </mba:forEach>
    	],			
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
