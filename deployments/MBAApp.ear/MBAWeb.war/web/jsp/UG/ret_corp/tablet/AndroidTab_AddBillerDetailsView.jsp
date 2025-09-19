<%@ include file="CommonInclude.jsp" %>

<%@ taglib prefix="fmt"
	uri="http://java.sun.com/jsp/jstl/fmt" %>

<fmt:setLocale value="${fn:getLangId(requestScope['UI_CACHE_MANAGER'])}" />
<fmt:setBundle basename="conf.addbillermessages" var="addbillermessages" />
<fmt:message bundle="${addbillermessages}" key="search.notfound"
	var="notfoundmessage"></fmt:message>

<Panel styleclass="HelpImg_PNL_generic">
				<mba:Help/>
</Panel>

<c:set var="count" value="0" />
<c:set var="biller" value="null" />

<c:forEach items="${ValueObject5}" var="billerOriginal"
	varStatus="i">

	<Panel id="BLAdd_PNL_1" styleclass="BL_PNL_AddButtonImageOuter1">

		<c:choose>
			<c:when
				test="${param.searchName ne null && cfn:length(param.searchName)>0}">
				<c:if
					test="${cfn:contains(cfn:toLowerCase(billerOriginal.name),cfn:toLowerCase(param.searchName))}">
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

			<Panel styleclass="BL_PNL_AddButtonImageInner1">
				<Button id="DetailsEntry" name="DetailsEntry" value="Login"
					type="button"
					anchor="AndroidTab_AddNewBillerDetailsEntry&amp;menuId=ADDBIL&amp;BILLER_INDEX=${i.index}"
					styleclass="ACop_PNL_submenuBTN"></Button>
				<Image imagesrc="disclosure.png" umeenabled="false"
					styleclass="BL_ImG_AddBillerImage" />
				<Label id="BLAdd_LBL_top1" styleclass="BL_LBL1">${biller.name}</Label>
				<Label id="BLAdd_LBL_bottom1" styleclass="BL_LBL2">${biller.billerDesc}</Label>
			</Panel>
		</c:if>
	</Panel>

	<c:set var="biller" value="null" />
</c:forEach>