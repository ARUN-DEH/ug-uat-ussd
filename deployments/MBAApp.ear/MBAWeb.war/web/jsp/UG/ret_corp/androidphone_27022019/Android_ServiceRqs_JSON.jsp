<%@ include file="CommonInclude.jsp" %>
{

<c:set var="OAO_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_FLAG']}" />
<c:set var="ODRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_FLAG']}" />
<c:set var="FDRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_FLAG']}" />
<c:set var="FDBFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_FLAG']}" />
<c:set var="LAO_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_FLAG']}" />
<c:set var="FDOFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_FLAG']}" />
<c:set var="applycc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_FLAG']}" />
<c:set var="LCR_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCR_FLAG']}" />
<c:set var="linkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCC_FLAG']}" />
<c:set var="delinkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['DLC_FLAG']}" />
<c:set var="ChangeLimtCC_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_FLAG']}" />


<c:choose>
<c:when test="${OAO_FLAG=='1'}">
"OA_OPEN":"<mba:out name="OA_OPEN" object="cache"/>",     
</c:when>
<c:otherwise>
"OA_OPEN":"N",
</c:otherwise>
</c:choose>


<c:choose>		
<c:when test="${ODRFlag=='1'}">
"DEMAND_DRAFT":"<mba:out name="DEMAND_DRAFT" object="cache"/>", 
</c:when>
<c:otherwise>
"DEMAND_DRAFT":"N",
</c:otherwise>
</c:choose>


<c:choose>
<c:when test="${FDOFlag=='1'}">
"FD_OPEN":"<mba:out name="FD_OPEN" object="cache"/>",
</c:when>
<c:otherwise>
"FD_OPEN":"N",
</c:otherwise>
</c:choose>
	
<c:choose>	
<c:when test="${FDRFlag=='1'}">
"FD_RENEWAL":"<mba:out name="FD_RENEWAL" object="cache"/>",
</c:when>
<c:otherwise>
"FD_RENEWAL":"N",
</c:otherwise>
</c:choose>



<c:choose>
<c:when test="${FDBFlag=='1'}">
"FD_BREAK":"<mba:out name="FD_BREAK" object="cache"/>",
</c:when>
<c:otherwise>
"FD_BREAK":"N",
</c:otherwise>
</c:choose>


<c:choose>
<c:when test="${LAO_FLAG=='1'}">
"LAO_OPEN":"<mba:out name="LAO_OPEN" object="cache"/>",
</c:when>
<c:otherwise>
"LAO_OPEN":"N",
</c:otherwise>
</c:choose>

   
<c:choose> 
<c:when test="${applycc_flag=='1'}">
"APPLY_CC":"<mba:out name="APPLY_CC" object="cache"/>",
</c:when>
<c:otherwise>
"APPLY_CC":"N",
</c:otherwise>
</c:choose>

<c:choose>
<c:when test="${LCR_FLAG=='1'}">
"LOST_CC":"<mba:out name="LOST_CC" object="cache"/>",
</c:when>
<c:otherwise>
"LOST_CC":"N",
</c:otherwise>
</c:choose>


<c:choose>
<c:when test="${linkcc_flag=='1'}">
"LINK_CC":"<mba:out name="LINK_CC" object="cache"/>",
</c:when>
<c:otherwise>
"LINK_CC":"N",
</c:otherwise>
</c:choose>


<c:choose>
<c:when test="${delinkcc_flag=='1'}">
"DELINK_CC":"<mba:out name="DELINK_CC" object="cache"/>",
</c:when>
<c:otherwise>
"DELINK_CC":"N",
</c:otherwise>
</c:choose>


<c:choose>
<c:when test="${ChangeLimtCC_flag=='1'}">
"CHANGE_CC":"<mba:out name="CHANGE_CC" object="cache"/>",
</c:when>
<c:otherwise>
"CHANGE_CC":"N",
</c:otherwise>
</c:choose>	

	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"

}
