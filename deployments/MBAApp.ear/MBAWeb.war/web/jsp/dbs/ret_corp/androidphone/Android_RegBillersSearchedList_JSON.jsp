<%@ include file="CommonInclude.jsp" %>
{
"billerSearchList":[

        <mba:forEach items="${ValueObject4}" var="regBillers">
			
							<mba:choose>
	<mba:when test='${regBillers.last}'>
			{                           
	"billerNickName":"<mba:out value="${regBillers.billerNickName}"/>",
	"billerName":"<mba:out value="${regBillers.billerName}"/>",
	"billerIndex":"<mba:out value="${regBillers.index}" />"
	}
			</mba:when>
				<mba:otherwise>
      {                           
										
	"billerNickName":"<mba:out value="${regBillers.billerNickName}"/>",
	"billerName":"<mba:out value="${regBillers.billerName}"/>",
	"billerIndex":"<mba:out value="${regBillers.index}" />"
	},
	</mba:otherwise>
	</mba:choose>
	</mba:forEach>
	],
		"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
</Android_RegBillersSearchedList>