<%@ include file="CommonInclude.jsp" %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>

    "TypeList":[
    
        <mba:forEach items="${TypeList}" var="typeList" varStatus="typeListPosition">
         {
             "TypeListDesc": "<mba:out value="${typeList.description}" />",
             "TypeListCode": "<mba:out value="${typeList.code}" />"
         }${!typeListPosition.last ? ',' : ''}
          </mba:forEach>
    	
    ],
    "currencyList": [
<mba:forEach items="${currencyList}" var="cocd" varStatus="position">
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
	],
	
	  "tenureTD":[
    
        <mba:forEach items="${TENURETD}" var="tenureTD" varStatus="tenureTDPosition">
         {
             "tenureTDDesc": "<mba:out value="${tenureTD.description}" />",
             "tenureTDCode": "<mba:out value="${tenureTD.code}" />"
         }${!tenureTDPosition.last ? ',' : ''}
          </mba:forEach>
    	
    ],
	
	"toddebitAcntType": [
	 <mba:forEach items="${DEBITACC_TYPE}" var="DebAcctypeList" varStatus="DebAcctypeListPosition">
         {
             "DebAcctypeListDesc": "<mba:out value="${DebAcctypeList.description}" />",
             "DebAcctypeListCode": "<mba:out value="${DebAcctypeList.code}" />"
         }${!DebAcctypeListPosition.last ? ',' : ''}
          </mba:forEach>
	],
                
		"accountsList":[
						<mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="position">
						 <c:if test="${accounts.productCategory ne 'CAL17' && accounts.productCategory ne 'SBL02'}"> 
						<mba:choose>
						<mba:when test='${position.last}'>
							{
										 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
										 "accountNumberPlain": "<mba:out value="${accounts.accountNumber}"/>",
											"index":"<mba:out value="${position.index}"/>",
											"accountBalance": "<mba:out value="${accounts.availableBalance}"/>",
											"pcType": "<mba:out value="${accounts.productCategory}"/>",
							}
							</mba:when>
								<mba:otherwise>
								{
								       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
								       	    "accountNumberPlain": "<mba:out value="${accounts.accountNumber}"/>",
										"accountBalance": "<mba:out value="${accounts.availableBalance}"/>",
										"pcType": "<mba:out value="${accounts.productCategory}"/>",
											"index":"<mba:out value="${position.index}"/>"
								},
										</mba:otherwise>
						</mba:choose>
						</c:if>
						</mba:forEach>
				],
				
				
				"todintrstPaymentOpt": [
				<mba:forEach items="${INT_PAY_OPTION}" var="IntPayypeList" varStatus="IntPaytypeListPosition">
         {
             "IntPayypeListDesc": "<mba:out value="${IntPayypeList.description}" />",
             "IntPayypeListCode": "<mba:out value="${IntPayypeList.code}" />"
         }${!IntPaytypeListPosition.last ? ',' : ''}
          </mba:forEach>
          ],
			
			"todRedIntOpt": [
				
				<mba:forEach items="${REDDEM_PAY_OPTION}" var="RedeemPayList" varStatus="RedeemPayListPosition">
         {
             "RedeemPayListDesc": "<mba:out value="${RedeemPayList.description}" />",
             "RedeemPayListCode": "<mba:out value="${RedeemPayList.code}" />"
         }${!RedeemPayListPosition.last ? ',' : ''}
          </mba:forEach>
          ],
          
          	 "todRenIntOpt": [
          	 
          	 <mba:forEach items="${RENEW_PAY_OPTION}" var="RenewPayList" varStatus="RednewPayListPosition">
         {
             "RenewPayListDesc": "<mba:out value="${RenewPayList.description}" />",
             "RenewPayListCode": "<mba:out value="${RenewPayList.code}" />"
         }${!RednewPayListPosition.last ? ',' : ''}
          </mba:forEach>
          ],
                
                
                "todRedeemOpt" : [
                
                <mba:forEach items="${REDEEM_PAYMENT_OPTION}" var="RedeemPayMentList" varStatus="RednewPayMentListPosition">
         {
             "RedeemPayMentListDesc": "<mba:out value="${RedeemPayMentList.description}" />",
             "RedeemPayMentListCode": "<mba:out value="${RedeemPayMentList.code}" />"
         }${!RednewPayMentListPosition.last ? ',' : ''}
          </mba:forEach>
                ],
				
				"principleMaturity":[
				
				<mba:forEach items="${PRINCIPAL_PAYMENT_OPTION}" var="PrincipalPayMentList" varStatus="PrincipalPayMentListPosition">
         {
             "PrincipalPayMentListDesc": "<mba:out value="${PrincipalPayMentList.description}" />",
             "PrincipalPayMentListCode": "<mba:out value="${PrincipalPayMentList.code}" />"
         }${!PrincipalPayMentListPosition.last ? ',' : ''}
          </mba:forEach>
          
         
						
		],
		 "RedeemaccountList":[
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
		

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"

}