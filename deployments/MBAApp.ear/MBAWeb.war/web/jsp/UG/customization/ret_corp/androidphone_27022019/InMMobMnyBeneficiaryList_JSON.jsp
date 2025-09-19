<%@ include file="CommonInclude.jsp" %>

{
		"beneficiaryDetails" : [
	<mba:if test="${ValueObject10==false}">
	<mba:forEach items="${ValueObject6}" var="benfList" varStatus="position">
	<mba:choose>
		<mba:when test='${position.last}'>
		{                           
			"beneficaryNickName":"<mba:out value="${benfList.beneficiaryNickName}" />",
			"beneficaryAccountNo":"<mba:out value="${benfList.mobileNumber}"/>", 
			"beneficiaryId":"<mba:out value="${benfList.beneficiaryId}" />",
			"aggregatorId":"<mba:out value="${benfList.aggregatorId}" />",
			"flag":"Beneficiary",
			"beneficiaryIndex":"<mba:out value="${position.index}" />"
			
		}
		</mba:when>
		<mba:otherwise>
		  {                           
			"beneficaryNickName":"<mba:out value="${benfList.beneficiaryNickName}" />",
			"beneficaryAccountNo":"<mba:out value="${benfList.mobileNumber}"/>", 
			"beneficiaryId":"<mba:out value="${benfList.beneficiaryId}" />",
			"aggregatorId":"<mba:out value="${benfList.aggregatorId}" />",
			"flag":"Beneficiary",
			"beneficiaryIndex":"<mba:out value="${position.index}" />"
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
