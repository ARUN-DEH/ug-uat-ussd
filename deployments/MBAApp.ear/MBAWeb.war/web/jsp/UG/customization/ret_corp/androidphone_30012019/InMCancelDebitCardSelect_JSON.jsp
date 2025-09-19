<%@ include file="CommonInclude.jsp"%>

{

"accountNumber":"<mba:out value="${ValueObject1[account_input2].accountNumber}" entity="ACCOUNTID" />",

"debitCardList": [	
<mba:forEach items="${ValueObject3}" var="variable" varStatus="position">		
	<mba:choose>					
		<mba:when test='${position.last}'>
			{			
				"debitCardNumber":"<mba:out value="${variable}" entity="DEBITCARDNO"/>",
				"debitCardIndex":"${position.index}",
				"nameOnCard":"${ValueObject4[position.index].CARDNAME}",
                "status":"${ValueObject4[position.index].CARDSTATUS}"
			}
		</mba:when>
		<mba:otherwise>
			{			
				"debitCardNumber":"<mba:out value="${variable}" entity="DEBITCARDNO"/>",
				"debitCardIndex":"${position.index}",
				"nameOnCard":"${ValueObject4[position.index].CARDNAME}",
                "status":"${ValueObject4[position.index].CARDSTATUS}"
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

		

