<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceDemandDraftLookup" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<!-- Right Panel bottom -->
	<Panel id="AcService_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="RequestDD" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_DD" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="Service.Request.Req.Demand.Draft"/>
			</Label>
		</Panel>

		<Panel id="Branch_Name" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_BRANCH" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Demand.Draft.Branch.Name"/>
			</Label>
			<Input id="BRANCH" name="BRANCH" type="text"  maxlength="<mba:out name="BRANCH_SIZE" object="cache"/>" styleclass="BP_Text_right_Transfer" />
		</Panel>

		<Panel id="city" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_CITY" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Service.Request.City"/>
			</Label>
			
			<Input id="CITY_NAME" name="CITY_NAME" type="text" maxlength="<mba:out name="CITY_SIZE" object="cache"/>" styleclass="BP_Text_right_Transfer" />
		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="AcService_IMG_PAGE_SEPERATOR" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
			<Button id="ResetDemandDraftLookup" name="ResetDemandDraftLookup" type="submit" bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="Service.Request.Button.Reset"/>
			</Button>
			<Button id="GetBranchDemandDraft" name="GetBranchDemandDraft" type="submit" value="GetBranchDemandDraft" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				 <mba:message key="Demand.Draft.Button.Get.Branch"/>
			</Button>
		</Panel>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceDemandDraftLookup" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		
	</Panel>

</Viewcontainer>