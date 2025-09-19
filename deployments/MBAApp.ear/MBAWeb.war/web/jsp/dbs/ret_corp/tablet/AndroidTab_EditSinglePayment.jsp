<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_EditSinglePayment" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

      
		
				<!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>
					
					<mba:set var="payment" value="${ValueObject4}"></mba:set>
					<mba:set var="selectedAccount" value="${ValueObject3}"></mba:set>
					<mba:set var="selectedBiller" value="${ValueObject9}"></mba:set>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="ViewSinglePmtEdit.Fromlabel" /></Label>


						<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
						<mba:forEach items="${ACCOUNTS}" var="account" varStatus="position">
							<Option value="${position.index}"
							<mba:choose>
								<mba:when test="${selectedAccount.accountNumber eq account.accountNumber}">
							selected="1"
							</mba:when>
							</mba:choose>
							
							><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Option>							
							</mba:forEach>
						</Select>


					</Panel>
					
					
					
					<mba:choose>
						<mba:when test="${payment.destinationEntityType eq 'B'}">
							<Panel id="date" styleclass="Transfers_Panel_Components">
								<Label styleclass="ACop_LBL_accDetleft">
								<mba:message key="ViewSinglePmtEdit.Tolabel" />
								</Label>
							<Label styleclass="ACop_LBL_accDetRightTransfer">
								<mba:out value="${selectedBiller.billerNickName}" />
							</Label>
		
		
							</Panel>
					</mba:when>
					<mba:otherwise>
						<Panel id="to" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ViewSinglePmtEdit.Tolabel" />
							</Label>
						<Select id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
							<mba:forEach items="${BILLER_LIST_DETAILS}" var="biller" varStatus="position" >
								<Option value="${position.index}"
								<mba:choose>
								<mba:when test="${selectedBiller.billerNickName eq biller.billerNickName}">
								selected="1"
								</mba:when>
								</mba:choose>
								
								><mba:out value="${biller.billerNickName}"/></Option>							
								</mba:forEach>
							</Select>
	
	
						</Panel>
					</mba:otherwise>
					</mba:choose>
					
					<Panel id="amt" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ViewSinglePmtEdit.Amtlabel" />
						</Label>
					<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" size="16" value="<mba:out value="${payment.totalAmount}"/>" styleclass="BP_Text_right_Transfer" />


					</Panel>
					
					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ViewSinglePmtEdit.Currlabel" />
						</Label>
						<mba:set var="currency" value="${payment.transactionCurrency}"></mba:set>
						<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
						<mba:forEach items="${ValueObject5}" var="cocd">
							<Option value="<mba:out value="${cocd.code}" />" 
							<mba:choose>
								<mba:when test="${cocd.code eq currency}">
							selected="1"
							</mba:when>
							</mba:choose>
							
							><mba:out value="${cocd.description}" /></Option>
							</mba:forEach>
						</Select>
					</Panel>
			
	

			
					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ViewSinglePmtEdit.Datelabel" />
						</Label>

						<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">
									<mba:out value="${TXNDATE}"/>			
						</Date>

					</Panel>
					
			
					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ViewSinglePmtEdit.Remarkslabel" />
						</Label>
						<Input id="REMARKS" name="REMARKS" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>


					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="EditViewSingleYes" type="submit" name="EditViewSingleYes" value="Login"					 
							styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							<mba:message key="ViewSinglePmtEdit.Button.Reset" />
						</Button>
						<Button id="ButtonConfirm" type="submit" value="ButtonConfirm" name="ButtonConfirm"					
							 styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
							<mba:message key="ViewSinglePmtEdit.Button.Confirm" />
						</Button>
					</Panel>
					
					<Input type="text" id="position" name="position" value="<mba:out name="position" object="cache"/>" hidden="1" />

				</Panel>
			

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
	

</Viewcontainer>
