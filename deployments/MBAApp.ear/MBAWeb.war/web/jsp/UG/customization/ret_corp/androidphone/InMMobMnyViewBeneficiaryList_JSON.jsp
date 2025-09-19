<%@ include file="CommonInclude.jsp" %>

{
		"beneficiaryList" : [
	<mba:if test="${ValueObject10==false}">
	<mba:forEach items="${ValueObject2}" var="benfList" varStatus="position">
	<mba:choose>
	     <mba:if test="${benfList.aggregatorId eq 'MP'}">
             <mba:set var="aggregatorName" value="M-Pesa"/>
          </mba:if>
          <mba:if test="${benfList.aggregatorId eq 'AM'}">
              <mba:set var="aggregatorName" value="Airtel Money"/>
          </mba:if>
	  
		<mba:when test='${position.last}'>
		{                           
			"beneficiaryNickname":"<mba:out value="${benfList.beneficiaryNickName}" />",
			"beneficiaryAccountNumber":"<mba:out value="${benfList.beneficiaryAccountNumber}"/>", 
			"beneficiaryAccountCurrency":"<mba:out value="${benfList.beneficiaryAccountCurrency}" />",
			"beneficiaryName":"<mba:out value="${benfList.beneficiaryName}" />",
			"beneficiaryType":"<mba:out value="${benfList.beneficiaryType}" />",
			"aggregatorId":"<mba:out value="${benfList.aggregatorId}" />",
			"beneficiaryId":"<mba:out value="${benfList.beneficiaryId}" />",
			"aggregatorName":"<mba:out value="${aggregatorName}" />",
			"flag":"Beneficiary",
			"beneficiaryIndex":"<mba:out value="${position.index}" />",
			"bankType":"<mba:out value="${benfList.bankType}" />"
		}
		</mba:when>
		<mba:otherwise>
		  {                           
			"beneficiaryNickname":"<mba:out value="${benfList.beneficiaryNickName}" />",
			"beneficiaryAccountNumber":"<mba:out value="${benfList.beneficiaryAccountNumber}"/>", 
			"beneficiaryAccountCurrency":"<mba:out value="${benfList.beneficiaryAccountCurrency}" />",
			"beneficiaryName":"<mba:out value="${benfList.beneficiaryName}" />",
			"beneficiaryType":"<mba:out value="${benfList.beneficiaryType}" />",
			"aggregatorId":"<mba:out value="${benfList.aggregatorId}" />",
			"beneficiaryId":"<mba:out value="${benfList.beneficiaryId}" />",
			"aggregatorName":"<mba:out value="${aggregatorName}" />",
			"flag":"Beneficiary",
			"beneficiaryIndex":"<mba:out value="${position.index}" />",
			"bankType":"<mba:out value="${benfList.bankType}" />"
		},
		</mba:otherwise>
	</mba:choose>
</mba:forEach>
</mba:if>

 ],

 
 <mba:if test= "${isIMPSRequired eq 'Y'}">
      <mba:choose>
      <mba:when test="${empty(ValueObject3)}">
			</mba:when>
		<mba:otherwise>
		"impsBeneficiaryList" : [
	 <mba:forEach items="${ValueObject3}" var="benf" varStatus="position">
	 <mba:choose>
			<mba:when test='${position.last}'>
			{                           
	   "beneficiaryNickname":"<mba:out value="${benf.benNickName}" />",
	   "benfType":"IMPS",
	   "IMPSBenfIndex":"<mba:out value="${position.index}" />"
			}
			</mba:when>
			<mba:otherwise>
 		 	{
 			"beneficiaryNickname":"<mba:out value="${benf.benNickName}" />",
 			 "benfType":"IMPS",
 			 "IMPSBenfIndex":"<mba:out value="${position.index}"/>"
 			},
 			</mba:otherwise>
</mba:choose>
	</mba:forEach>
	],
      </mba:otherwise>
      </mba:choose>
      </mba:if>
      	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	

}
