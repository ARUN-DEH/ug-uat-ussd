<%@ include file="CommonInclude.jsp"%>
{

 "billersList" : [

<mba:choose>
	<mba:when test="${empty(ValueObject2)}">

	</mba:when>
	<mba:otherwise>
	

		<mba:forEach items="${ValueObject2}" var="regBillers"
			varStatus="position">
			<mba:choose>
			<mba:when test='${position.last}'>
			{
			"billerNickName":"<mba:out value="${regBillers.billerNickName}||${regBillers.subscriptionId}" entity="BILLER"/>",
			"billerName":"<mba:out value="${regBillers.billerName}" />",
			"flag":"Biller",
			"billerIndex":"<mba:out value="${position.index}" />",
			"billerLogo":"<mba:out value="${regBillers.billerLogo}" />",
			"businessCategory":"<mba:out value="${regBillers.businessCategory}" />",
			"businessCategoryDesc":"<mba:out value="${regBillers.businessCategoryDesc}" />",
			"consumerCode":"<mba:out value="${regBillers.consumerCode}" />"
			}
			</mba:when>
				<mba:otherwise>
			{

			"billerNickName":"<mba:out value="${regBillers.billerNickName}||${regBillers.subscriptionId}"  entity="BILLER"/>",
			"billerName":"<mba:out value="${regBillers.billerName}" />",
			"flag":"Biller",
			"billerIndex":"<mba:out value="${position.index}" />",
			"billerLogo":"<mba:out value="${regBillers.billerLogo}" />",
			"businessCategory":"<mba:out value="${regBillers.businessCategory}" />",
			"businessCategoryDesc":"<mba:out value="${regBillers.businessCategoryDesc}" />",
			"consumerCode":"<mba:out value="${regBillers.consumerCode}" />"
			},
			</mba:otherwise>
			</mba:choose>
		</mba:forEach>

	</mba:otherwise>
</mba:choose>

], 

"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"

 }

