<%@ include file="CommonInclude.jsp"%>
{ 
		"certificateList" : [
        <mba:forEach items="${CERT_LIST_COCD}" var="certList" varStatus="certListPosition">
         {
             "certificateListDesc": "<mba:out value="${certList.description}" />",
             "certificateListCode": "<mba:out value="${certList.code}" />"
         }${!certListPosition.last ? ',' : ''}
          </mba:forEach>
    	],
		
		

		
		"fromCifs" : [
	<mba:if test="${ValueObject10==false}">
	<mba:forEach items="${ValueObject2}" var="benfList" varStatus="position">
	<mba:choose>
		<mba:when test='${position.last}'>
		{                           
			"cifNo":"<mba:out value="${benfList.cifId}" />",
			"index":"<mba:out value="${position.index}" />"
			
		}
		</mba:when>
		<mba:otherwise>
		  {                           
			"cifNo":"<mba:out value="${benfList.cifId}" />",
			"index":"<mba:out value="${position.index}" />"
			
		},
		</mba:otherwise>
	</mba:choose>
</mba:forEach>
</mba:if>

 ],
		
		"fromAccounts":[
						<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNo":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNo":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],	
		
	

		
		
		
		"idTypeList" : [
        <mba:forEach items="${IDENTIFTN_LIST_COCD}" var="idType" varStatus="idTypePosition">
         {
             "idTypeListDesc": "<mba:out value="${idType.description}" />",
             "idTypeListCode": "<mba:out value="${idType.code}" />"
         }${!idTypePosition.last ? ',' : ''}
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
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
