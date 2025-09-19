<%@ taglib prefix="mba"  uri="/mba.tld"%>

<Panel halign="center"  >
	<Image id="Headerimage1" imagesrc="green1.png" umeenabled="false"  styleclass="FinacleLogoStyle_image"/>
	<Image id="Lineimage1" imagesrc="line.png" umeenabled="false"  styleclass="FinacleLogoStyle_line_3"  />

	<Image id="Headerimage2" imagesrc="green2.png" umeenabled="false"  styleclass="FinacleLogoStyle_image1_3"/>
	<Image id="Lineimage2" imagesrc="line.png" umeenabled="false"  styleclass="FinacleLogoStyle_line1_3"  />

	<Image id="Headerimage3" imagesrc="selected_three.png" umeenabled="false"  styleclass="FinacleLogoStyle_image2_3"/>
</Panel>

<Panel  halign="center" layout="horizontal" >
	<Label id="Details" styleclass="LabelTransaction_UM_3_1">
		<fmt:message key="Breadcrumbs.Details"/>
	</Label>
	<Label id="Reason" styleclass="LabelTransaction_UM_3_2">
		<fmt:message key="Breadcrumbs.Reason"/>
	</Label>
	<Label id="Completion" styleclass="LabelTransaction_UM_3_3_Bold">
		<fmt:message key="COMPLETION"/>
	</Label>
</Panel>