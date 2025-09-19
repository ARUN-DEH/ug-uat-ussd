<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_InitiateSingleRecurringPaymentsView" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

	<!-- Right Panel bottom -->
	<Panel id="AcTransfer_PNL_Workflow" layout="vertical" vscrollable="true" styleclass="RightMainPaneL_Style">

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewPmt.FromLabel" />
			</Label>


			<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
				<mba:forEach items="${ACCOUNTS}" var="accounts" varStatus="position">
					<Option value="<mba:out value="${position.index}" />"
						<mba:if test="${position.index==0}">
							selected="1"
								</mba:if>
						>
						<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" />
					</Option>
				</mba:forEach>
			</Select>


		</Panel>

		<Panel id="to" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewPmt.ToLabel" />
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
				<mba:out value="${BILLER_LIST_DETAILS[CREDIT_ACCOUNT].billerNickName}" />
			</Label>

		</Panel>




		<Panel id="date" styleclass="Transfers_Panel_Components"
			sepspacing="0">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewPmt.Datelabel" />
						</Label>
			<Panel id="DateSmall" layout="horizontal"
				styleclass="Transfers_Panel_Components_Radio_View">
				<Date id="TXN_DATE_FROM" name="TXN_DATE_FROM" format="<mba:message key="MBTab_DateFormat"/>"
					styleclass="Transfer_date_right_transfer">
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
					</Date>
				<Date id="TXN_DATE_TO" name="TXN_DATE_TO" format="<mba:message key="MBTab_DateFormat"/>" 
					styleclass="Transfer_date_right_View">
						${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
					</Date>
			</Panel>
		</Panel>
		
	

		<Panel id="Details" styleclass="Transfers_Panel_Components_Radio_Details">
				<Label styleclass="ACop_LBL_accDetleftDet">
				<mba:message key="ViewPmt.Detailslabel" />
				</Label>
				
				<Panel id="holidayOptions"  layout="vertical"  sepspacing="0" left="34%" styleclass="Panel_Components_Radio_Small" >
					<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
						<Input type="radio" id="ViewType" name="ViewType"
						 styleclass="Transfer_radio_right_date"  value="S" checked="1" 	/>
						<Label styleclass="ACop_LBL_accDetleft"  >
							<mba:message key="ViewPmt.Singlelabel" />
						</Label>
						
					</Panel>
					
					<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
						<Input type="radio" id="ViewType" name="ViewType"
						 styleclass="Transfer_radio_right_date"  value="R"/>
						<Label styleclass="ACop_LBL_accDetleft"  >
							<mba:message key="ViewPmt.Reclabel" />
						</Label>
						
					</Panel>
					
					<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
						<Input type="radio" id="ViewType" name="ViewType"
						 styleclass="Transfer_radio_right_date"  value="I" 	/>
						<Label styleclass="ACop_LBL_accDetleft"  >
							<mba:message key="ViewPmt.Incomplabel" />
						</Label>
						
					</Panel>
					
					<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
						<Input type="radio" id="ViewType" name="ViewType"
						 styleclass="Transfer_radio_right_date"  value="C"	/>
						<Label styleclass="ACop_LBL_accDetleft"  >
							<mba:message key="ViewPmt.Complabel" />
						</Label>
						
					</Panel>
				</Panel>

		</Panel>
		
		<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

			</Panel>

		<Panel id="buttons" styleclass="Transfers_Panel_Components"
			sepspacing="0" layout="horizontal">
			<Button id="ResetView" name="ResetView" bgimagesrc="secondary_action_grey.png" type="button" value="Login"
				anchor="AndroidTab_ViewPmtUrlRq" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="ViewPmt.Button.Reset" />
			</Button>
			<Button id="ButtonGo" name="ButtonGo" type="submit"
				value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="ViewPmt.Button.Go" />
			</Button>
		</Panel>

	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
</Viewcontainer>
