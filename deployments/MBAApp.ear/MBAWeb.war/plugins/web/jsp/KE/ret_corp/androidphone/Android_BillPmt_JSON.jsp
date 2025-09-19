<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{									
"billerList" : [
<mba:forEach items="${ValueObject2}" var="biller" varStatus="position">
{
		"billerName": "<mba:out value="${biller.billerName}"/>",
		"billerNickName": "<mba:out value="${biller.billerNickName}"/>",
		"billerLogo":"${biller.billerLogo}",
		"businessCategory":"<mba:out value="${biller.businessCategory}" />",
		"consumerCode":"<mba:out value="${biller.consumerCode}" />",
		"billerIndex": "<mba:out value="${biller.index}"/>"
}${!position.last ? ',' : ''}
</mba:forEach>
],

"currencyList" : [
<mba:forEach items="${ValueObject3}" var="cocd" varStatus="position">
{
	"currencyDesc": "<mba:out value="${cocd.description}" />",
	"currencyCode": "<mba:out value="${cocd.code}" />"
}${!position.last ? ',' : ''}
</mba:forEach>
],
					
"frequencyType" : [
<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">			
				
				{
										
							"frequencyTypeDesc": "<mba:out value="${cocd.description}" />",
							"frequencyTypeCode": "<mba:out value="${cocd.code}" />"
				}${!position.last ? ',' : ''}

</mba:forEach>
],

"holidayList" : [
<mba:forEach items="${ValueObject4}" var="cocd" varStatus="position" >
{
	"holidayDesc": "<mba:out value="${cocd.description}" />",
	"holidayCode": "<mba:out value="${cocd.code}" />"
}${!position.last ? ',' : ''}
</mba:forEach>
],			
"businessCategoryList":<mba:out value="${businessCategoryDescription}" />,						
"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",			
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"			
}
