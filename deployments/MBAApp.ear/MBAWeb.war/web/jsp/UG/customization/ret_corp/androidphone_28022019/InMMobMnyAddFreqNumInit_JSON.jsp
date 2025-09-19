<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>




	
	"ServiceProviderDropDown" : [
        <mba:forEach items="${SERVICE_PROVIDER_LIST}" var="ServiceProvider" varStatus="ServiceProviderPosition">
         {
             "serviceProviderDesc": "<mba:out value="${ServiceProvider.description}" />",
             "serviceProviderValue": "<mba:out value="${ServiceProvider.code}" />"
         }${!ServiceProviderPosition.last ? ',' : ''}
          </mba:forEach>
    	],
	
			

			

	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
