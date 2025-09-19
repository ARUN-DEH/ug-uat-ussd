<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceCreditCardLostContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
      
	<Panel id="AcService_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
			<Label id="LBLDeLinkCard" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="ServiceReq.CCApplyCard.LBLReportLostCard"/>
			</Label>
		</Panel>

		<Panel id="CardNo" styleclass="Transfers_Panel_Components">
			<Label id="LBLCreditCardNbr" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.CCLinkCard.LBLCreditCardNbr"/>
			</Label>
			
			<Label id="LBLCreditCardNbright" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:out value="${CREDIT_CARD_VO[CARDNO].accId}" entity="CREDITCARDNO" />
			</Label>
		</Panel>

		<Panel id="Remarks" styleclass="Transfers_Panel_Components">
			<Label id="LBLRemarks" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferSingle.RemarksLabel"/>
			</Label>

			<Label id="LBLRemarksright" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REMARKS" object="cache" />	
			</Label>
		</Panel>					
		<mba:authorization/>		
		
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
				
				<Button id="Modify" name="Modify" type="button" bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain"> 
					<mba:message key="Open.Account.Button.Modify"/>
						<Events>
							<Event type="click" action="onbackkeypressed"/>
						</Events>
				</Button>
				
				<c:if test="${LCR_ONLINE=='Y'}">	
					<Button id="SubmitOnlineRq" name="SubmitOnlineRq" type="submit" value="SubmitOnline" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
						<mba:message key="Demand.Draft.Button.Submit.online"/>
					</Button>
				</c:if>
				
				<c:if test="${LCR_OFFLINE=='Y'}">
					<Button id="SubmitOFFlineRq" name="SubmitOFFlineRq" type="submit" value="SubmitOFFline" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
						<mba:message key="Demand.Draft.Button.Submit.RM"/>					
					</Button>
				</c:if>
		</Panel>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceCreditCardLostContinue" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
		
	</Panel>	
</Viewcontainer>