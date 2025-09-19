<%@ include file="CommonInclude.jsp" %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>
	

		"frmAccountList":[
							<mba:forEach items="${ValueObject1}" var="accounts" varStatus="frmindex">
							<mba:choose>
							<mba:when test='${frmindex.last}'>
			{
					"accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
					    <mba:choose>
							<mba:when test="${not empty PRIMARY_ACCOUNTID && accounts.accountNumber eq PRIMARY_ACCOUNTID}">
								"selected":"true",
							</mba:when>
							<mba:otherwise>
								"selected":"false",
							</mba:otherwise>
				</mba:choose>
			        "accountNumber":"<mba:out value="${accounts.accountNumber}"/>",
					"index":"<mba:out value="${frmindex.index}"/>",
					"accountNickName": "<mba:out value="${accounts.accountNickName}"  />" ,
					"accountBalance":"<mba:out value="${accounts.accountBalance}"/>"
			}
							</mba:when>
							<mba:otherwise>
			{
					"accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
					    <mba:choose>
							<mba:when test="${not empty PRIMARY_ACCOUNTID && accounts.accountNumber eq PRIMARY_ACCOUNTID}">
								"selected":"true",
							</mba:when>
							<mba:otherwise>
								"selected":"false",
							</mba:otherwise>
				</mba:choose>
					"accountNumber":"<mba:out value="${accounts.accountNumber}"/>",				   
					"index":"<mba:out value="${frmindex.index}"/>",
					"accountNickName": "<mba:out value="${accounts.accountNickName}"  />",
					"accountBalance":"<mba:out value="${accounts.accountBalance}"/>"
			},
							</mba:otherwise>
							</mba:choose>	
							</mba:forEach>
	],					
					
"branchList":[
						<mba:forEach items="${ValueObject7}" var="branch" varStatus="position">
						<mba:choose>
							<mba:when test='${position.last}'>
			{
					    "branchName":"<mba:out value="${branch.branchName}" />",
						"index":"<mba:out value="${position.index}"/>"
			}
							</mba:when>
							<mba:otherwise>
				{
						"branchName":"<mba:out value="${branch.branchName}" />",
						"index":"<mba:out value="${position.index}"/>"
				},
				</mba:otherwise>
				</mba:choose>
				</mba:forEach>
				],
		"taxOperative":[
						{
							"type":"No",
							"value":"No"
						},
						{
							"type":"Yes",
							"value":"Yes"
						}
		],
				"principleMaturity":[
						{
							"type":"Renew",
							"value":"Renew"
						},
						{
							"type":"Redeem",
							"value":"Redeem"
						}
		],
		"transferType":[
						{
							"type":"Account",
							"value":"MyAcc"
						},
						{
							"type":"Cheque",
							"value":"Cheque"
						}
		],	

		"interestInstructions":[
						{
							"type":"Renew",
							"value":"RenInt"
						},
						{
							"type":"Redeem",
							"value":"RedInt"
						}
		],

		

"renewalOptions":[						
								<mba:forEach items="${ValueObject5}" var="inflow" varStatus="position">
								<mba:choose>
							<mba:when test='${position.last}'>
			{
					    "desc":"<mba:out value="${inflow.description}" />",
						"code":"<mba:out value="${inflow.code}"/>"
			}
							</mba:when>
							<mba:otherwise>
			{
					    "desc":"<mba:out value="${inflow.description}" />",
						"code":"<mba:out value="${inflow.code}"/>"
			},
								
							</mba:otherwise>
							</mba:choose>
							
			                </mba:forEach>
   ],
	
"redeemOptions":[		
								<mba:forEach items="${ValueObject5}" var="inflow" varStatus="position">
								<mba:choose>
								<mba:when test='${position.last}'>
			{
					    "desc":"<mba:out value="${inflow.description}" />",
						"code":"<mba:out value="${inflow.code}"/>"
			}
							</mba:when>
							<mba:otherwise>
			{
						"desc":"<mba:out value="${inflow.description}" />",
						"code":"<mba:out value="${inflow.code}"/>"
								
			},
								
							</mba:otherwise>
							</mba:choose>
			                </mba:forEach>

			  ],

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
  "mbParam":"<mba:mbparam/>"

}