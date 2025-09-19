<%@ include file="CommonInclude.jsp" %>

<mba:cget var="BILLER_INDEX" name="BILLER_INDEX"/>

<Viewcontainer id="AndroidTab_BillerDeleteSubmit" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcService_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow"
		layout="vertical" vscrollable="true">


		<Panel styleclass="HelpImg_PNL_generic">
				<mba:Help/>
		</Panel>


		<Panel id="PNL_Remarks" styleclass="AcDem_PNL_HoldcompanyLONG" layout="horizontal"  sepspacing="0" >

			<Label styleclass="AcDem_LBL_HoldISINleft">
				<mba:message key="ManageBiller.Label.Remarks" />
			</Label>
			<Input id="Remarks" name="Remarks" type="textarea" styleclass="AcDem_INP_DHoldCompLONG"   />

		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">

			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>

		<mba:authorization />

		<Panel id="buttons" styleclass="Transfers_Panel_Components"
			sepspacing="0" layout="horizontal">
			<Button id="ButtonCancel" name="ButtonCancel" type="button"
				bgimagesrc="secondary_action_grey.png" value="ButtonCancel"
				anchor="AndroidTab_RegBillersList&amp;menuId=MODBIL&amp;BILLER_INDEX=0&amp;CLICKED=VIEWBILL"
				styleclass="Button_rightGrey_TransferMain">
				<mba:message key="ManageBiller.Button.Cancel" />
			</Button>
			<Button id="SubmitBillerDeleteRq" type="submit" value="SubmitBillerDeleteRq"
				bgimagesrc="primary_action_blue.png" name="SubmitBillerDeleteRq"
				styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="ManageBiller.Button.Continue" />
			</Button>
		</Panel>

		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"
			value="AndroidTab_BillerDeleteSubmit" hidden="1" />
		
		<Input type="text" id="ValueObject10" name="ValueObject10"
			value="${BILLER_INDEX}" hidden="1" />
		
			
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />

	</Panel>

</Viewcontainer>