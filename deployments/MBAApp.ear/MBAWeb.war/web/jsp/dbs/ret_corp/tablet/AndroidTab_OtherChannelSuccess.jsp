<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>
<Viewcontainer id="AndroidTab_OtherChannelSuccess" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	
<!-- main Heading -->

		<!-- Main body -->
				
					<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

		<!-- main Heading -->
	
			
		<mba:forEach var="channal" items="${resultMap}"  varStatus="counter"> 	
		
			<Panel id="AcOpdet_PNL_DATE" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
				<Label id="AcOpdet_LBL_DATERANGE" styleclass="AcDem_LBL_HoldISINleft"  >
					<mba:out value="${channal.key}" />
				</Label>
				<Label id="AcOpdet_LBL_DATERANGE" styleclass="AcDem_LBL_HoldISINleft"  >
					<mba:out value="${channal.value}" />
				</Label>
			</Panel>
		
		</mba:forEach>
				 
			<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="Payment_IMG_Page_seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
			</Panel>
		<!-- Main body -->
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
			<Button id="Cancel" name="Cancel" type="button"  value="Login" anchor="AndroidTab_SelfAuditDateEnquiry" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				OK
			</Button>
		</Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_OtherChannelSelectionConfirmation" hidden="1" />
	
		</Panel>
	
</Viewcontainer>