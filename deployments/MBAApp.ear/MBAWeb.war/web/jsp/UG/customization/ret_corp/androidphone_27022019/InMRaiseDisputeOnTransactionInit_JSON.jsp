<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

"typeofAccountlist" : [
        <mba:forEach items="${TYPE_ACC_LIST}" var="acctypeList" varStatus="acctypePosition">
         {
             "typeofAccountlistDesc": "<mba:out value="${acctypeList.description}" />",
             "typeofAccountlistCode": "<mba:out value="${acctypeList.code}" />"
         }${!acctypePosition.last ? ',' : ''}
          </mba:forEach>
    	],

<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>

"OperativeaccountsList":[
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
						
							"index":"<mba:out value="${position.index}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],
				"loanAccountsList":[	
										
					<mba:forEach items="${ValueObject3}" var="accounts" varStatus="position">
					<mba:choose>					
				    <mba:when test='${position.last}'>
					     {
						      "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						      "index":"<mba:out value="${position.index}"/>",
						      "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>",
							  "balance": "<mba:out value="${accounts.accountBalance}"/>",
							"accountNickName": "<mba:out value="${accounts.accountNickName}"  />" 
					     }
				    </mba:when>
				    
				    </mba:choose>	
					</mba:forEach> 
			    ],
				
 "depositAccountsList":[	
										
					<mba:forEach items="${ValueObject2}" var="accounts" varStatus="position">
					<mba:choose>					
				    <mba:when test='${position.last}'>
					     {
						      "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						      "index":"<mba:out value="${position.index}"/>",
						      "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>",
							  "balance": "<mba:out value="${accounts.accountBalance}"/>",
							"accountNickName": "<mba:out value="${accounts.accountNickName}"  />" 
					     }
				    </mba:when>
				    <mba:otherwise>
					     {
					 	      "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						      "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>",
							  "balance": "<mba:out value="${accounts.accountBalance}"/>",
							  "accountNickName": "<mba:out value="${accounts.accountNickName}"  />"
					     },
					</mba:otherwise>
				    </mba:choose>	
					</mba:forEach> 
			    ],
			    "debitCardList" : [
		<mba:forEach items="${ValueObject3}" var="variable" varStatus="position">
		<mba:choose>
			<mba:when test='${position.last}'>
			{
				"debitCardIndex":"<mba:out value="${position.index}"  />",
				"debitCardNumber":"<mba:out value="${variable}"  entity="DEBITCARDNO" />"
			}
			</mba:when>
			<mba:otherwise>
			{					
		       	"debitCardIndex":"<mba:out value="${position.index}"  />",
				"debitCardNumber":"<mba:out value="${variable}"  entity="DEBITCARDNO" />"				       	
	       	},
			</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],

"creditCardList":[
						<mba:forEach items="${ValueObject4}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "creditcardNumber":"<mba:out value="${accounts.accId}" entity="CREDITCARDNO"/>",
			          
			            "index":"<mba:out value="${position.index}"/>"
			}
						</mba:when>
						<mba:otherwise>
			{
			            "creditcardNumber":"<mba:out value="${accounts.accId}" entity="CREDITCARDNO"/>",
			          
			            "index":"<mba:out value="${position.index}"/>"
						
			},		
						</mba:otherwise>
						</mba:choose>
			             </mba:forEach>
						 ],
			
					

	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
