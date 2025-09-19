<%@ taglib prefix="mba"  uri="/mba.tld"%>

	<Panel halign="center" >
		<Image id="Headerimage1" imagesrc="selected_one.png"  styleclass="FinacleLogoStyle_imageUM" umeenabled="false" />
		<Image id="Lineimage1" imagesrc="line.png" styleclass="FinacleLogoStyle_lineUM" umeenabled="false" />
		<Image id="Headerimage2" imagesrc="unselected_two.png" styleclass="FinacleLogoStyle_imageUM_1" umeenabled="false" />
		<Image id="Lineimage2" imagesrc="line.png" styleclass="FinacleLogoStyle_lineUM_1" umeenabled="false" />
		<Image id="Headerimage3" imagesrc="unselected_three.png" styleclass="FinacleLogoStyle_imageUM_2" umeenabled="false" />
		<Image id="Lineimage3" imagesrc="line.png" styleclass="FinacleLogoStyle_lineUM_2" umeenabled="false" />
		<Image id="Headerimage4" imagesrc="unselected_four.png" styleclass="FinacleLogoStyle_imageUM_3" umeenabled="false" />
		<Image id="Lineimage4" imagesrc="line.png" styleclass="FinacleLogoStyle_lineUM_3" umeenabled="false" />
		<Image id="Headerimage5" imagesrc="unselected_five.png" styleclass="FinacleLogoStyle_imageUM_4" umeenabled="false" />
	</Panel>

	<Panel halign="center"  layout="horizontal">
		<Label id="BasicInfo" textalignment="left" styleclass="LabelTransaction_UM_Bold">
			<fmt:message key="Breadcrumbs.BasicInfo"/>
		</Label>	
		<Label id="AllowedTxns" textalignment="left" styleclass="LabelTransaction_UM">
			<fmt:message key="Breadcrumbs.AllowedTxns"/>
		</Label>
		<Label id="EnablerDevices" textalignment="left" styleclass="LabelTransaction_UM">
			<fmt:message key="Breadcrumbs.EnablerDevices"/>
		</Label>
		<Label id="Confirmation" textalignment="left" styleclass="LabelTransaction_UM">
			<fmt:message key="CONFIRMATION"/>
		</Label>
		<Label id="Completion" textalignment="left" styleclass="LabelTransaction_UM">
			<fmt:message key="COMPLETION"/>
		</Label>
	</Panel>