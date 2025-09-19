<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceCreditCardLink" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
				<Panel id="AcService_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>
					
					<Panel id="ReportLostCard" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_ServiceHeading">
							<mba:message key="ServiceReq.CCLinkCard.LBLLinkCard"/>
						</Label>
					</Panel>
					
					<Panel id="CardNo" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCLinkCard.LBLCreditCardNbr"/>
						</Label>
						<Input id="CARDNO" name="CARDNO" value="<mba:out name="CARDNO" object="cache" />" size="<mba:out name="CARDNO_SIZE" object="cache" />" type="number" placeholder="Enter Credit Card Number" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="mailAddr" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCApplyCard.LBLMailingAdd"/>
						</Label>						
						<Input id="MADDR" name="MADDR" maxlength="150" type="textarea" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"	styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
					
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_ServiceCreditCardLinkBTNURLRq&amp;menuId=LCCREQ" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="ServiceReq.ServiceStatReq.BtnReset"/>
						</Button>
						<Button id="Confirm" name="Confirm" type="submit" value="Confirm" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="ServiceReq.ServiceStatReq.BtnContinue"/>
						</Button>
					</Panel>
					<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceCreditCardLink" hidden="1" />
				<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
				<mba:mbparam/>
				
			</Panel>
</Viewcontainer>