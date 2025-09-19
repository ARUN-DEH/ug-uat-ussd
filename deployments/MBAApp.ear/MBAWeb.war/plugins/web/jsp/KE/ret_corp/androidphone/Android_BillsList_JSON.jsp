<%@ include file="CommonInclude.jsp" %>
{
	
"billerList":[ 
				<mba:forEach items="${PendingBillList}" var="bill" varStatus="position">
			<mba:if test="${not empty bill.beneficiaryName}">
								<mba:choose>
								<mba:when test='${position.last}'>
									{
											"billBeneficiaryName":"<mba:out value="${bill.beneficiaryName}"/>",
											"billAmount":"<mba:out value="${bill.amount}"/>",
											"billDueDate":"<mba:out value="${bill.dueDate}"/>",
											"billID":"<mba:out value="${bill.billId}"/>",
											"billIndex": "<mba:out value="${position.index}"/>",
											"beneficiaryNickName":"<mba:out value="${bill.beneficiaryNickName}"/>",
											"consumerCode":"<mba:out value="${bill.consumerCode}"/>",
											"billerLogo":"",
											"minimumAmount":"<mba:out value="${bill.minimumAmount}"/>",
											"billerCategoryDesc":"<mba:out value="${bill.billerCategoryDesc}"/>",
											"billerCategory":"<mba:out value="${bill.billerCategory}"/>"
											
										
											
											
									}
								</mba:when>
								<mba:otherwise>
									{
											"billBeneficiaryName":"<mba:out value="${bill.beneficiaryName}"/>",
											"billAmount":"<mba:out value="${bill.amount}"/>",
											"billDueDate":"<mba:out value="${bill.dueDate}"/>",
											"billID":"<mba:out value="${bill.billId}"/>",
											"billIndex": "<mba:out value="${position.index}"/>",
											"beneficiaryNickName":"<mba:out value="${bill.beneficiaryNickName}"/>",
											"consumerCode":"<mba:out value="${bill.consumerCode}"/>",
											"billerLogo":"",
											"minimumAmount":"<mba:out value="${bill.minimumAmount}"/>",
											"billerCategoryDesc":"<mba:out value="${bill.billerCategoryDesc}"/>",
											"billerCategory":"<mba:out value="${bill.billerCategory}"/>"
									
									},	
									</mba:otherwise>
									</mba:choose>					
			</mba:if>
				</mba:forEach>
	],
				
"rejectedbillList":[	
				<mba:forEach items="${RejectedBillList}" var="rejBill" varStatus="rejPosition" >
				<mba:if test="${not empty rejBill.beneficiaryName}">
							<mba:choose>
							<mba:when test='${rejPosition.last}'>
							{
									"billerName":"<mba:out value="${rejBill.beneficiaryName}"/>",
									"billerNickName":"<mba:out value="${rejBill.beneficiaryNickName}"/>",
									"amount":"<mba:out value="${rejBill.amount}"/>",
									"minimumAmount":"<mba:out value="${rejBill.minimumAmount}"/>",
									"billerCurrency":"<mba:out value="${rejBill.currency}"/>",
									"consumerCode":"<mba:out value="${rejBill.consumerCode}"/>",
									"dueDate":"<mba:out value="${rejBill.dueDate}"/>",
									"billDate":"<mba:out value="${rejBill.dueDate}"/>",
									"expiryDate":"<mba:out value="${rejBill.expiryDate}"/>",
									"billId":"<mba:out value="${rejBill.billId}"/>",
									"billIndex": "<mba:out value="${rejPosition.index}"/>"
							}
							</mba:when>
							<mba:otherwise>
							{
									"billerName":"<mba:out value="${rejBill.beneficiaryName}"/>",
									"billerNickName":"<mba:out value="${rejBill.beneficiaryNickName}"/>",
									"amount":"<mba:out value="${rejBill.amount}"/>",
									"minimumAmount":"<mba:out value="${rejBill.minimumAmount}"/>",
									"billerCurrency":"<mba:out value="${rejBill.currency}"/>",
									"consumerCode":"<mba:out value="${rejBill.consumerCode}"/>",
									"dueDate":"<mba:out value="${rejBill.dueDate}"/>",
									"billDate":"<mba:out value="${rejBill.dueDate}"/>",
									"expiryDate":"<mba:out value="${rejBill.expiryDate}"/>",
									"billId":"<mba:out value="${rejBill.billId}"/>",
									"billIndex": "<mba:out value="${rejPosition.index}"/>"
							},
							</mba:otherwise>
							</mba:choose>
			</mba:if>				
		</mba:forEach>
		],
				
"ServerDate":"${SERVER_BUSINESS_DATE}",
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}