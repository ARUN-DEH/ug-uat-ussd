<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceOpenAccountSubmit" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<!-- Right Panel bottom -->
	<Panel id="AcService_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>
		
		<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_openheading" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="Service.Request.Open.Operative.Account"/>
			</Label>
		</Panel>

		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_Processingdate" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Account.Processing.Date"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="PROCESS_DATE" object="cache" />
			</Label>
		</Panel>

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_amt" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Account.Min.Opening.Account"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="USERENTEREDAMOUNT" object="cache" />
			</Label>
		</Panel>

		<Panel id="currency" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_cur" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Account.Currency"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="USERCHOSENCURRENCYDESC" object="cache" />
			</Label>
		</Panel>

		<Panel id="Acc_number" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_Accnumber" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Service.Request.Account.Number"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="USERCHOSENACCID" object="cache" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		<Panel id="opBranch" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_opBranch" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Account.Operative.Branch"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="OPERATIVEBRANCHDESC" object="cache" />
			</Label>
		</Panel>

		<Panel id="Name" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_Name" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Account.Name"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="USERNAME" object="cache" />
			</Label>
		</Panel>

		<Panel id="address" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_address" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Account.Address"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="ADDRESS" object="cache" />
			</Label>
		</Panel>

		<Panel id="city" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_city" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Service.Request.City"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="CITY" object="cache" />
			</Label>
		</Panel>

		<Panel id="postcode" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_postcode" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Account.Postal.Code"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="PINCODE" object="cache" />
			</Label>
		</Panel>

		<Panel id="country" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_country" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Account.Country"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="COUNTRYNAME" object="cache" />
			</Label>
		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="AcService_IMG_line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<mba:authorization/>

		<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_ONLINE']}" />
		<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_OFFLINE']}" />

		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
			
			<Button id="Modify" name="Modify" type="button" value="Modify" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="Open.Account.Button.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
			
			<c:if test="${online=='Y'}">
				<Button id="Submit" name="Submit" type="submit" value="Submit Online" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Open.Account.Button.Submit"/>
				</Button>
			</c:if>
			
			<c:if test="${offline=='Y'}">
				<Button id="SubmitOFFline" name="SubmitOFFline" type="submit" value="SubmittoRM" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Open.Account.Button.Submit"/>
				</Button>
			</c:if>
		</Panel>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceOpenAccountSubmit" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>	

	</Panel>

</Viewcontainer>