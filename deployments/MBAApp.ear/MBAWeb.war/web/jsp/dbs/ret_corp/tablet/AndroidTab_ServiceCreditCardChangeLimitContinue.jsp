<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ServiceCreditCardChangeLimitContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">      
	<!-- Right Panel bottom -->
	<Panel id="AcService_PNL_Workflow" >
		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
			<Label id="lblChangelimit" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="ServiceReq.CCChangeLimit.LBLChangeLimit"/>
			</Label>
		</Panel>
		
		<Panel id="CardNo" styleclass="Transfers_Panel_Components">
			<Label id="LBLCreditCardNbr" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.CCLinkCard.LBLCreditCardNbr"/>
			</Label>
			
			<Label id="LBLCreditCardNbright" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:out name="CARD_NO" object="cache" entity="CREDITCARDNO"/>
			</Label>
		</Panel>

		<Panel id="NewLimit" styleclass="Transfers_Panel_Components">
			<Label id="LBLNewLimit" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.CCChangeLimit.LBLNewLimit"/>
			</Label>

			<Label id="LBLMailingAddright" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="NEWLIMIT" object="cache" />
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
		
	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_OFFLINE']}" />
			
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
			
			<Button id="Modify" name="Modify" type="button" bgimagesrc="secondary_action_grey" value="Login" styleclass="Button_rightGrey_TransferMain"> 
				<mba:message key="Open.Account.Button.Modify"/>
					<Events>
				<Event type="click" action="onbackkeypressed"/>
			</Events>
			</Button>
			
			<c:if test="${online=='Y'}">	
				<Button id="SubmitOnline" name="SubmitOnline" type="submit" value="SubmitOnline" bgimagesrc="primary_action_blue" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.online"/>
				</Button>
			</c:if>
			
			<c:if test="${offline=='Y'}">
				<Button id="SubmitOFFline" name="SubmitOFFline" type="submit" value="SubmitOFFline" bgimagesrc="primary_action_blue" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.RM"/>					
				</Button>
			</c:if>
		</Panel>
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceCreditCardChangeLimitContinue" hidden="1" />
	</Panel>	
</Viewcontainer>
