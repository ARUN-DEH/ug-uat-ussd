<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceDemandDraftContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<c:set var="acc"  value="${requestScope['UI_CACHE_MANAGER'].cache['ACCOUNT_NO']}" />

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

		<Panel id="Acc_number" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_ACCOUNT_NUMBER" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Service.Request.Account.Number"/>
			</Label>
			<Label id="AcService_LBL_ACCOUNT_ID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${acc}" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		<Panel id="Beneficiary" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_BNF_NAME" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Demand.Draft.Beneficiary.Name"/>
			</Label>
			<Label id="AcService_LBL_BNF_NAME_VAL" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="BENIF_NAME" object="cache" />
			</Label>
		</Panel>

		<Panel id="Payable" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_CITY" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Demand.Draft.Payable.City"/>
			</Label>
			<Label id="AcService_LBL_CITY_VAL" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="CITY" object="cache" />
			</Label>
		</Panel>
					
		<Panel id="Amount" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_AMOUNT" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Demand.Draft.Amount"/>
			</Label>
			<Label id="AcService_LBL_AMOUNT_VAL" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="AMOUNT" object="cache" />
			</Label>
		</Panel>
					
		<Panel id="Branch" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_BRANCH_NAME" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Demand.Draft.Branch.Name"/>
			</Label>
			<Label id="AcService_LBL_BRANCH" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="BRANCH" object="cache" />
			</Label>
		</Panel>
					
		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="AcService_IMG_PAGE_SERPRATOR" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<mba:authorization/>
					
		<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_ONLINE']}" />
		<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_OFFLINE']}" />
					
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

			<Button id="ModifyDemandDraft" name="ModifyDemandDraft" type="button" value="ModifyDemandDraft" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMainLeft">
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
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceDemandDraftContinue" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		

	</Panel>
	
</Viewcontainer>