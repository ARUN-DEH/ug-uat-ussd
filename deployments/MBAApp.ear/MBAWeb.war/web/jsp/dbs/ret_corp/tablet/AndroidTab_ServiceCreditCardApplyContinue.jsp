<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ServiceCreditCardApplyContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">      
<!-- Right Panel bottom -->
	<Panel id="AcService_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>
	
		<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
			<Label id="lblApply" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="ServiceReq.CCApplyCard.LBLApply"/>
			</Label>
		</Panel>
	
		<Panel id="Name" styleclass="Transfers_Panel_Components">
			<Label id="lblName" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.CCApplyCard.LBLName"/>
			</Label>
			<Label id="lblNameright" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:out name="NAME" object="cache" />
			</Label>
		</Panel>
	
		<Panel id="mailAddr" styleclass="Transfers_Panel_Components">
			<Label id="lblMailingAdd" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.CCApplyCard.LBLMailingAdd"/>
			</Label>
		
			<Label id="lblMailingAddright" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="MADDR" object="cache" />
			</Label>
		</Panel>
	
	
		<Panel id="DOB" styleclass="Transfers_Panel_Components">
			<Label id="lblDOB" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.CCApplyCard.LBLDOB"/>
			</Label>
		
			<Label id="lblDOBright" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="DOB" object="cache" />
			</Label>	
		</Panel>
	
		<Panel id="income" styleclass="Transfers_Panel_Components">
			<Label id="lblIncome" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.CCApplyCard.LBLIncomeperMonth"/>
			</Label>
			<Label id="lblIncomeright" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="INCOME_DESC" object="cache" />
			</Label>
		</Panel>			
	
	 	<Panel id="occupation" styleclass="Transfers_Panel_Components">
			<Label id="lblOccupation" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.CCApplyCard.LBLOccupation"/>
			</Label>
			<Label id="lblOccupationright" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="OCCUPATION_DESC" object="cache" />
			</Label>				
		</Panel>
	
		<Panel id="cardtype" styleclass="Transfers_Panel_Components">
			<Label id="lblTypeofCard" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.CCApplyCard.LBLTypeofCard"/>
			</Label>
			<Label id="lblTypeofCardright" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="CARDTYPE_DESC" object="cache" />
			</Label>				
		</Panel>
	
		 <mba:authorization/>
		 
		<c:set var="online" value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_ONLINE']}" />
		<c:set var="offline" value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_OFFLINE']}" />
					
		
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
			<Button id="ModifyCreditCardApply" name="ModifyCreditCardApply" type="button" value="ModifyDemandDraft" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="Open.Account.Button.Modify"/>
			<Events>
				<Event type="click" action="onbackkeypressed"/>
			</Events>
			</Button>
		
			 <c:if test="${online=='Y'}">
				<Button id="SubmitOnline" name="SubmitOnline" type="submit" value="Submit Online" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.online"/>
				</Button>
			 </c:if>
		
			 <c:if test="${offline=='Y'}">
				<Button id="SubmitOFFline" name="SubmitOFFline" type="submit" value="Submit to RM" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.RM"/>
				</Button>
			 </c:if>
		</Panel>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceCreditCardApplyContinue" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
				
	</Panel>
</Viewcontainer>
