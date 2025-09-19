<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceCreditCardLinkContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
      
		<Panel id="AcService_PNL_Workflow" >

			<Panel id="help" styleclass="Transfers_Panel_Components_Help">
				<mba:Help/>
			</Panel>

			<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
				<Label styleclass="ACop_LBL_ServiceHeading">
					<mba:message key="ServiceReq.CCLinkCard.LBLLinkCard"/>
				</Label>
			</Panel>

			<Panel id="CardNo" styleclass="Transfers_Panel_Components">
				<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="ServiceReq.CCLinkCard.LBLCreditCardNbr"/>
				</Label>
				
				<Label styleclass="ACop_LBL_accDetRightTransfer" >
					<mba:out name="CARDNO" object="cache" />
				</Label>
			</Panel>

			<Panel id="mailAddr" styleclass="Transfers_Panel_Components">
				<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="ServiceReq.CCApplyCard.LBLMailingAdd"/>
				</Label>

				<Label styleclass="ACop_LBL_accDetRightTransfer">
					<mba:out name="MADDR" object="cache" />
				</Label>

			</Panel>
					
			
			 <mba:authorization/>

			
			<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCC_ONLINE']}" />
			<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCC_OFFLINE']}" />
			
			<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
				<Button id="modifyCardLink" name="modifyCardLink" type="button" bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain">
					<mba:message key="Open.Account.Button.Modify"/>
					<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
				</Button>
				
			<c:if test="${offline=='Y'}">	
				<Button id="SubmitOFFline" name="SubmitOFFline" type="submit" value="SubmitOFFline" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.RM"/>
				</Button>
			</c:if>
				
			<c:if test="${online=='Y'}">
				<Button id="SubmitOnline" name="SubmitOnline" type="submit" value="SubmitOnline" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.online"/>
				</Button>
			</c:if>
			</Panel>
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceCreditCardLinkContinue" hidden="1" />
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
			<mba:mbparam/>
			
		</Panel>
</Viewcontainer>