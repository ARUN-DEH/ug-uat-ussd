<%@ taglib prefix="mba"  uri="/mba.tld"%>

<Panel halign="center"  >
	<Image id="Headerimage1" imagesrc="green1.png" umeenabled="false"  styleclass="FinacleLogoStyle_image"/>
	<Image id="Lineimage1" imagesrc="line.png" umeenabled="false"  styleclass="FinacleLogoStyle_line_3"  />

	<Image id="Headerimage2" imagesrc="selected_two.png" umeenabled="false"  styleclass="FinacleLogoStyle_image1_3"/>
</Panel>

<Panel  halign="center" layout="horizontal" >
	<Label id="Details" styleclass="LabelTransaction_UM_3_1">
		<fmt:message key="Breadcrumbs.Details"/>
	</Label>
	<Label id="completion" styleclass="LabelTransaction_UM_3_2_Bold">
		<fmt:message key="COMPLETION"/>
	</Label>
</Panel>