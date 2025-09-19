<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<%@ taglib prefix="mbafn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<fmt:setLocale value="${mbafn:getLangId(requestScope['UI_CACHE_MANAGER'])}"/>
<fmt:setBundle basename="conf.addbillermessages"  var="addbillermessages" />
<fmt:message bundle="${addbillermessages}" key="search.notfound" var="notfoundmessage"></fmt:message>
<c:choose>
	<c:when test="${param.searchName!=null and fn:length(param.searchName)!=0}">
	
	<c:set var="roottag" value="Android_AddNewBillerSearch" scope="request"></c:set>
	</c:when>
	<c:otherwise>
	<c:set var="roottag" value="Android_AddNewBillerInit"  scope="request"></c:set>
	</c:otherwise>
</c:choose>
{
		<c:set var="count" value="0" />
		<c:set var="biller" value="null" />	
"billerList":[		
	<c:forEach items="${ValueObject5}"  var="billerOriginal" varStatus="i" >
	
			<c:choose>
				<c:when test="${param.searchName ne null && fn:length(param.searchName)>0}">
					<c:if test="${fn:contains(fn:toLowerCase(billerOriginal.name),fn:toLowerCase(param.searchName))}">
						<c:set var="biller" value="${billerOriginal}">
						</c:set>
					</c:if>
				</c:when>
				<c:otherwise>
					<c:set var="biller" value="${billerOriginal}">
					</c:set>
				</c:otherwise>
			</c:choose>
	<c:if test="${biller!='null'}">
	<c:set var="count" value="1" />
	<mba:choose>
			<mba:when test='${i.last}'>
			{
												"billerName":"${biller.name }",
												"billerId":"${biller.billerId}",
												"billerDesc":"${biller.billerDesc }",
												"billerIndex":"${i.index}",
												"billerLogo":"${biller.billerLogo}"
			}
			</mba:when>
				<mba:otherwise>
	{
		
												"billerName":"${biller.name }",
												"billerId":"${biller.billerId}",
												"billerDesc":"${biller.billerDesc }",
												"billerIndex":"${i.index}",
												"billerLogo":"${biller.billerLogo}"
												
	},
		</mba:otherwise>
</mba:choose>		
			</c:if>
			<c:set var="biller" value="null"   />
	</c:forEach>			
		],	
		
	<c:if test="${count=='0'}">
		
		            "errorMessage":"${notfoundmessage }",  
		           
	
	</c:if>
	
	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
}

