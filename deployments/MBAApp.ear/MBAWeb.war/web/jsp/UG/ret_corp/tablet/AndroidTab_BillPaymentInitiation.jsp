<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BillPaymentInitiation" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

      
		
				<!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Bills.Label.From" /></Label>


						<Select id="INITOR_ACCOUNT" name="INITOR_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
						<mba:forEach items="${ValueObject1}" var="account">
							<Option value="<mba:out value="${account.accountNumber}" />|<mba:out value="${account.accountType}" />|<mba:out value="${account.bankCode}" />|<mba:out value="${account.branchCode}" />|<mba:out value="${account.currencyCode}" />|<mba:out value="${account.accountNickName}" />"><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Option>							
							</mba:forEach>
						</Select>


					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Bills.Label.Currency" />
						</Label>
						<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
						<mba:forEach items="${ValueObject3}" var="cocd">
							<Option value="<mba:out value="${cocd.code}" />"><mba:out value="${cocd.description}" /></Option>
							</mba:forEach>
						</Select>
					</Panel>

				

					

					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Bills.Label.To" />
						</Label>
					<Label styleclass="ACop_LBL_accDetRightTransfer">
					 <mba:out name="BILLER_NICK_NAME" object="cache" />
						</Label>


					</Panel>

					<Panel id="To" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Bills.Label.Amount" />
						</Label>
					<Label styleclass="ACop_LBL_accDetRightTransfer">
					 <mba:out name="BilAmtRq" object="cache" />
						</Label>


					</Panel>

	
					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Bills.Label.Date" />
						</Label>

						<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">
							${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }							
						</Date>

					</Panel>
					
			
					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Bills.Label.Remarks" />
						</Label>
						<Input id="TextRemarks" name="TextRemarks" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>


					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="ButtonReset" name="ButtonReset" type="submit" value="ButtonReset"							 
							styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							<mba:message key="General.Button.Reset" />
						</Button>
						<Button id="ButtonContinue" name="ButtonContinue" type="submit" value="ButtonContinue"							
							 styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
							<mba:message key="General.Button.Continue" />
						</Button>
					</Panel>

				</Panel>
			

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
	

</Viewcontainer>
