<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

{	
	<mba:set var="tagValueMap"  value="${responseTagValue}" />
	
	<mba:set var="appListTagValueMap" value="${appListResponseTagValue}" />
	
	"labelKeySet":"<mba:out name="labelKeySet" object="cache" />|<mba:out name="labelKeySetAppList" object="cache" />",
	
	<mba:forEach items="${labelKeyArray}" var="lkarr" varStatus="position">
	
		<mba:set var="getValue"  value="${fn:split(lkarr,'^')[1]}" />
					
		<mba:if test="${tagValueMap[getValue] ne null and tagValueMap[getValue] ne ''}">
		
		"${getValue}":"<mba:out value="${tagValueMap[getValue]}"/>",
		</mba:if>
					
	</mba:forEach>
	
	<mba:forEach items="${labelKeyArrayAppList}" var="lkarr" varStatus="position">
	
		<mba:set var="getValue"  value="${fn:split(lkarr,'^')[1]}" />
		
		"${getValue}":"<mba:out value="${appListTagValueMap[getValue]}"/>",
			
	</mba:forEach>
				
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
			
			
}