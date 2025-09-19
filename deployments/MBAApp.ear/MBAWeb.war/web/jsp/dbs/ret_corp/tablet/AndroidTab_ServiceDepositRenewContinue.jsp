<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceDepositRenewContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcService_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_FD" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="Service.Request.Renew.Fixed.Deposit"/> 
			</Label>
		</Panel>

		<Panel id="Acc_number" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_ACC_NUMBER" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Service.Request.Account.Number"/>
			</Label>

			<Label id="AcService_LBL_ACC_ID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		<Panel id="OpenHeadingSmall" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_REN_INSTRUCTION" styleclass="ACop_LBL_ServiceHeadingSmall">
				<mba:message key="Open.Deposit.Renewal.Instruction"/>
			</Label>
		</Panel>

		<Panel id="type" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_REN_TYPE" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Renewal.Type"/>
			</Label>

			<Label id="AcService_LBL_REN_DISPLAY" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="RENEWAL_DISPLAY" object="cache" />
			</Label>
		</Panel>

		<Panel id="period" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_PERIOD" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Account.Period"/>
			</Label>
		
			<Label id="AcService_LBL_DURATION_MONTHS" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="DURATION_MONTHS" object="cache" /> months   <mba:out name="DURATION_DAYS" object="cache" /> days
			</Label>
		</Panel>

		<Panel id="IntCal" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_INT_INSTRUCTION" bstyleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Account.Interest.Instruction"/>
			</Label>
			
			<Label id="AcService_LBL_INSTRUCTION_TYPE" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="INSTRUCTION_TYPE" object="cache" /> <mba:out name="INOUTFLOW_DISPLAY" object="cache" />
			</Label>
		</Panel>
					
		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="AcService_IMG_PAGE_SEPERATOR" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<mba:authorization/>
		
		<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_ONLINE']}" />
		<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_OFFLINE']}" />

		<Panel id="buttons" width="100%" top="672dp" marginright="48dp" sepspacing="0" layout="horizontal" height="48dp">

			<Button id="Modify" name="Modify" type="button" value="Modify" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMainLeft">
				<mba:message key="Open.Account.Button.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>

			<c:if test="${online=='Y'}">
				<Button id="SubmitOnline" name="SubmitOnline" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.online"/>
				</Button>
			</c:if>

			<c:if test="${offline=='Y'}">
				<Button id="SubmitToRM" name="SubmitToRM" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.RM"/>
				</Button>
			</c:if>

		</Panel>
	    
		 	<Input type="text" id="depositDurationMonths" name="depositDurationMonths" value="<mba:out name="depositDurationMonths" object="cache"/>" hidden="1" />

			<Input type="number" id="depositDurationDays" name="depositDurationDays" value="<mba:out name="depositDurationDays" object="cache"/>" hidden="1" />

			<Input type="text" id="Deposit_Account" name="Deposit_Account" value="<mba:out name="Deposit_Account" object="cache"/>" hidden="1" />
			
			<Input type="text" id="InstructType" name="InstructType" value="<mba:out name="InstructType" object="cache"/>" hidden="1" />

			<Input type="text" id="Inflow" name="Inflow" value="<mba:out name="Inflow" object="cache"/>" hidden="1" />

			<Input type="text" id="Outflow" name="Outflow" value="<mba:out name="Outflow" object="cache"/>" hidden="1" />
			
			<Input type="text" id="RENEWAL" name="RENEWAL" value="<mba:out name="RENEWAL" object="cache"/>" hidden="1" />
			
			<Input type="text" id="Redeem_Account" name="Redeem_Account" value="<mba:out name="Redeem_Account" object="cache"/>" hidden="1" />
			
			
  		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceDepositRenewContinue" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
	
	</Panel>

</Viewcontainer>