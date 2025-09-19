<%@ include file="CommonInclude.jsp"%>
{

"accountDetailsList":[
<mba:choose>
				<mba:set value="${sessionScope['NEWACCOUNTID']}" var="NEWACCOUNTID"></mba:set>
				<mba:when test="${ not empty NEWACCOUNTID }">
            {
 				 "accountNumber":"<mba:out value="${NEWACCOUNTID}" entity="ACCOUNTID" />",
 				 "accountIndex": "",
				"accountNickName": "",
				"selected":"true"
				
	        }
	           </mba:when>
	<mba:otherwise>
	
	<mba:forEach items="${ValueObject1}" var="accountsVariable" varStatus="accountsPosition">
			{
				
				"accountNumber": "<mba:out value="${accountsVariable.accountNumber}" entity="ACCOUNTID" />",
				"accountIndex": "<mba:out value="${accountsPosition.index}"  />",
				"accountNickName": "<mba:out value="${accountsVariable.accountNickName}"  />",
						<mba:choose>
							<mba:when test="${not empty PRIMARY_ACCOUNTID && accountsVariable.accountNumber  eq PRIMARY_ACCOUNTID}">
								"selected":"true"
							</mba:when>
							<mba:otherwise>
								"selected":"false"
							</mba:otherwise>
						</mba:choose>
		}${accountsPosition.last?'':',' }
		</mba:forEach>
		
		</mba:otherwise>
</mba:choose>
			
	
		
		
	],
	
	
"cardTypeList":[
    <mba:forEach items="${CRTP}" var="details" varStatus="descPosition">
		<mba:choose>					
			<mba:when test='${descPosition.last}'>
				{			
				"cardTypeIndex":"<mba:out value="${descPosition.index}" />",
					"cardType":"<mba:out value="${details.description}" />"
				}
			</mba:when>
			<mba:otherwise>
				{			
				"cardTypeIndex":"<mba:out value="${descPosition.index}" />",
					"cardType":"<mba:out value="${details.description}" />"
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

