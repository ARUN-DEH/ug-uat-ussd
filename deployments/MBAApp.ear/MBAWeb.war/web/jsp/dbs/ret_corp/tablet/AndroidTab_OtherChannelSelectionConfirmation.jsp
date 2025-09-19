<%@ include file="CommonInclude.jsp" %>

<mba:set var="NewRegisteredChannels" value="${NEW_REG_FLAVORS}"/>
<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>

<Viewcontainer id="AndroidTab_OtherChannelSelectionConfirmation" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	
<!-- main Heading -->

		<!-- Main body -->
				
					<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

		<!-- main Heading -->
		
		<!-- Main body -->


	
		<Panel id="AcOpdet_PNL_DATE" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
			<Label id="AcOpdet_LBL_DATERANGE" styleclass="AcDem_LBL_HoldISINleft"  >
				<mba:message key="More.ChannelSelection.Confirm"/>
			</Label>
		</Panel>
		
		<mba:if test="${NewRegisteredChannels.size()!='0'}">
			<Panel id="AcOpdet_PNL_DATE" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
				<Label id="AcOpdet_LBL_DATERANGE" styleclass="AcDem_LBL_HoldISINleft"  >
					<mba:message key="More.ChannelRegistrations.Confirm"/>
				</Label>
			</Panel>
			<mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 	
			 	<mba:if test="${NewRegisteredChannels.contains(channal.getChannal_code())}">
					<Panel id="AcOpdet_PNL_DATE" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
						<Label id="AcOpdet_LBL_DATERANGE" styleclass="AcDem_LBL_HoldISINleft"  >
							<mba:out value="${channal.getChannal_Name()}" />
						</Label>
					</Panel>
				</mba:if>
	 		</mba:forEach>
		</mba:if>
		
		<mba:if test="${NewDeRegisteredChannels.size()!='0'}">
			<Panel id="AcOpdet_PNL_DATE" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
				<Label id="AcOpdet_LBL_DATERANGE" styleclass="AcDem_LBL_HoldISINleft"  >
					<mba:message key="More.ChannelDeRegistrations.Confirm"/>
				</Label>
			</Panel>
			<mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 	
			 	<mba:if test="${NewDeRegisteredChannels.contains(channal.getChannal_code())}">
					<Panel id="AcOpdet_PNL_DATE" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
						<Label id="AcOpdet_LBL_DATERANGE" styleclass="AcDem_LBL_HoldISINleft"  >
							<mba:out value="${channal.getChannal_Name()}" />
						</Label>
					</Panel>
				</mba:if>
	 		</mba:forEach>
	 		<mba:authorization/>
		</mba:if>

	<!-- 	<Panel id="line" styleclass="Transfers_Panel_Components">
					<Image id="Payment_IMG_Page_seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel> -->
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
			<Button id="Cancel" name="Cancel" type="button"  value="Login" anchor="AndroidTab_SelfAuditDateEnquiry" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				<mba:message key="More.SelfEnrollment.Button.Cancel"/>
			</Button>
			<Button id="OtherChannelConfirm" name="OtherChannelConfirm" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
				<mba:message key="Panel.CCTransDet.Button.submit"/>
			</Button>
		</Panel>


	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_OtherChannelSelectionConfirmation" hidden="1" />
	
		</Panel>
	
</Viewcontainer>