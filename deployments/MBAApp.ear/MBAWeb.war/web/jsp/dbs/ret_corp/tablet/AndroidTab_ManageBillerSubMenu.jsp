<%@ include file="CommonInclude.jsp" %>

<mba:cget var="billers" name="REGD_BILLERS"/>

<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png"
	layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0"
	vscrollable="true">

	<Panel id="Payment__PNL_RegisteredBiller" styleclass="ACop_PNL_submenuSP_Main">
		<Button id="Payment_PNL_Biller_submenu" name="Payment_PNL_Biller_submenu"
			type="button" styleclass="ACop_PNL_submenuBTN" value="details"
			anchor="AndroidTab_PaymentIMPSBenificiary"></Button>
		<Image imagesrc="unselected.png" umeenabled="false" styleclass="SubImgStyle" />
		<Label id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle">
			<mba:message key="PaymentSingle.HeaderLabel.Biller" />
		</Label>
	</Panel>
	
	<Image imagesrc="blue_seperator.png" umeenabled="false"
		styleclass="SubLineImgStyle" />

	<mba:forEach items="${billers}" var="biller" varStatus="position">
	
		<Panel id="AcOpDetail__PNL_operative" styleclass="ACop_PNL_submenuSP">
		
		<mba:choose>
		<mba:when test="${BILLER_INDEX eq position.index}">
			<Button id="ProceedButton1" name="ProceedButton1" type="button"
				value="Login" anchor="AndroidTab_RegBillerDetails&amp;BILLER_INDEX=${position.index}&amp;menuId=MODBIL" styleclass="ACop_PNL_submenuBTN11">
				<mba:out value="${biller.billerName}" /> - <mba:out value="${biller.billerNickName}" />
			</Button>
		</mba:when>
		<mba:otherwise>
			<Button id="ProceedButton1" name="ProceedButton1" type="button"
				value="Login" anchor="AndroidTab_RegBillerDetails&amp;BILLER_INDEX=${position.index}&amp;menuId=MODBIL" styleclass="ACop_PNL_submenuBTN">
				<mba:out value="${biller.billerName}" /> - <mba:out value="${biller.billerNickName}" />
			</Button>
		</mba:otherwise>
		</mba:choose>
		
		
		<Line styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />
		</Panel>
	</mba:forEach>

	<Image imagesrc="blue_seperator.png" umeenabled="false"
		styleclass="SubLineImgStyle" />

</Panel>