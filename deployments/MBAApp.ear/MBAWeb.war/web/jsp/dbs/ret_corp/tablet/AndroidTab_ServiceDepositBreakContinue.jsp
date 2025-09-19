<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceDepositBreakContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
      
	<Panel id="AcService_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_FD" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="Service.Request.Break.Fixed.Deposit"/>
			</Label>
		</Panel>

		<Panel id="Deposit_Acc" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_ACCOUNTS" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Service.Request.Deposit.Accounts"/>
			</Label>
			
			<Label id="AcService_LBL_ACCOUNT_ID" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		<Panel id="Amt_broken" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_AMT_BROKEN" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Break.Account.Amount.Broken"/>
			</Label>

			<Label id="AcService_LBL_AMOUNT" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="AMOUNT" object="cache" />
			</Label>
		</Panel>
					
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_ACC_DATE" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Account.Date"/>
			</Label>
			
			<Label id="AcService_LBL_DATE" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="DATE" object="cache" />
			</Label>
		</Panel>
					
		<Panel id="ProceedsTo" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_TO" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Account.Transfer.proceeds.to"/>
			</Label>
			
			<Label id="AcService_LBL_TRANSFER_TYPE" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TRANSFER_TYPE" object="cache" />
			</Label>
		</Panel>
		<c:set var="Transfermode"  value="${requestScope['UI_CACHE_MANAGER'].cache['TRANSFERTYPE']}" />
		<c:if test="${Transfermode=='account'}">
			<Panel id="ProceedsTo" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_ACCOUNT_NO" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Break.Account.no"/>
				</Label>
			
				<Label id="AcService_LBL_ACCOUNT_ID" styleclass="ACop_LBL_accDetRightTransfer">
					<mba:out name="DEPSITACCOUNT" object="cache" entity="ACCOUNTID"/>
				</Label>
			</Panel>
		</c:if>
			
		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="AcService_IMG_PAGE_SEPERATOR" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
        </Panel>

		<mba:authorization/>
		
		<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_ONLINE']}" />
		<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_OFFLINE']}" />
		
		<Panel id="buttons" width="100%" top="672dp" marginright="48dp" sepspacing="0" layout="horizontal" height="48dp">

			<Button id="Modify" name="Modify" type="button" value="Modify" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain">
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
		
			<Input type="number" id="AMOUNT" name="AMOUNT" value="<mba:out name="AMOUNT" object="cache"/>" hidden="1" />

			<Input type="text" id="Deposit_Account" name="Deposit_Account" value="<mba:out name="Deposit_Account" object="cache"/>" hidden="1" />

			<Input type="text" id="DATE" name="DATE" value="<mba:out name="DATE" object="cache"/>" hidden="1" />

			<Input type="text" id="TRANSFERTYPE" name="TRANSFERTYPE" value="<mba:out name="TRANSFERTYPE" object="cache"/>" hidden="1" />
			
			<Input type="text" id="DEPSITACCOUNT" name="DEPSITACCOUNT" value="<mba:out name="DEPSITACCOUNT" object="cache"/>" hidden="1" />
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceDepositBreakContinue" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
	
	</Panel>

</Viewcontainer>