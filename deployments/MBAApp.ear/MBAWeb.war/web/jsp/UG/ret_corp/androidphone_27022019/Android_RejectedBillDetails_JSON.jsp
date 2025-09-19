<%@ include file="CommonInclude.jsp" %>
{
			"billerName":"<mba:out name="BILLER_NAME" object="cache" />",
			"billerNickName":"<mba:out name="BILLER_NICK_NAME" object="cache" />",
							
	
				"consumerDetails":[
				<mba:forEach items="${ValueObject4}" var="consumerCode" varStatus="position">
				<mba:choose>
				<mba:when test='${position.last}'>
				{
					"consumerCodeFieldName":"<mba:out value="${consumerCode.fieldName}" />",
					"consumerCodeFieldValue":"<mba:out value="${consumerCode.fieldValue}" />"
							

				}
				</mba:when>
				<mba:otherwise>
				{
					"consumerCodeFieldName":"<mba:out value="${consumerCode.fieldName}" />",
					"consumerCodeFieldValue":"<mba:out value="${consumerCode.fieldValue}" />"
				},
				</mba:otherwise>				
				</mba:choose>
				</mba:forEach>
				],	
				
			"billDate":"<mba:out name="BILL_DATE" object="cache" />",
			"billCurrency":"<mba:out name="BilAmtCurrency" object="cache" />",
			"billAmount":"<mba:out name="BilAmtRq" object="cache" />",
			"dueDate":"<mba:out name="DUE_DATE" object="cache" />",
										
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
					
}	
		