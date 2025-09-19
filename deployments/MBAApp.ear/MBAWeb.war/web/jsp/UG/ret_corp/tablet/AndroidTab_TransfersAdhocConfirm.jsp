<%@ include file="CommonInclude.jsp" %>





	<Viewcontainer id="AndroidTab_TransfersAdhocConfirm" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

					<Panel id="AcTransfer_PNL_Workflow" styleclass="RightMainPaneL_Style" layout="vertical"  vscrollable="true" >	
		
						
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">	
						<mba:Help/>
					</Panel>	
							
				<Panel id="from" styleclass="Transfers_Panel_Components">	
					<Label styleclass="ACop_LBL_accDetleft"><mba:message  key="ViewInCompPmt.Fromlabel"/></Label>	
					<Label styleclass="ACop_LBL_accDetRightTransfer" >	
						<mba:out name="FROM_ACCOUNT" object="cache" entity="ACCOUNTID" />	
					</Label>	
				</Panel>	
				<Panel id="to" styleclass="Transfers_Panel_Components">		
					<Label styleclass="ACop_LBL_accDetleft"><mba:message  key="ViewInCompPmt.Tolabel"/></Label>		
					<Label styleclass="ACop_LBL_accDetRightTransfer" >		
						<mba:out name="Beneficiary" object="cache" />		
					</Label>			
				</Panel>
				<Panel id="accountNo" styleclass="Transfers_Panel_Components">		
					<Label styleclass="ACop_LBL_accDetleft"><mba:message  key="TransfersAdhoc.BeneficiaryAccountNo"/></Label>		
					<Label styleclass="ACop_LBL_accDetRightTransfer" >		
						<mba:out name="CREDIT_ACCOUNT" object="cache" entity="ACCOUNTID" />		
					</Label>		
				</Panel>		
				<Panel id="network" styleclass="Transfers_Panel_Components">		
					<Label styleclass="ACop_LBL_accDetleft"><mba:message  key="TransfersAdhoc.BeneficiaryNetwork"/></Label>		
					<Label styleclass="ACop_LBL_accDetRightTransfer" >		
						<mba:out name="NETWORK_DISPLAY" object="cache" />		
					</Label>		
				</Panel>			
				<Panel id="amount" styleclass="Transfers_Panel_Components">		
					<Label styleclass="ACop_LBL_accDetleft">		
						<mba:message  key="TransfersAdhoc.BeneficiaryAmount"/>		
						</Label>		
						<Label styleclass="ACop_LBL_accDetRightTransfer" >		
						<mba:out name="AMT_CUR_DISP" object="cache" />		
						</Label>		
					</Panel>		
					<Panel id="remarks" styleclass="Transfers_Panel_Components">		
					<Label styleclass="ACop_LBL_accDetleft">		
						<mba:message  key="TransferSingle.RemarksLabel"/>		
					</Label>		
					<Label styleclass="ACop_LBL_accDetRightTransfer">		
						<mba:out name="REMARKS" object="cache" />		
					</Label>		
				</Panel>		
				
				
				<mba:if test="${not empty(ValueObject5)}">	
				
				<Panel id="BEN_PNL_ConfirmationDetailsVia" styleclass="BEN_PNL_bgclor" >

						<Label id="BEN_LBL_ConfirmationDetailsVia" styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryHomeCont.ConfirmationDetailsVia"/></Label>

						

					</Panel>	
				
				<mba:forEach items="${ValueObject5}" var="notificationDetails" varStatus="rowCounter" >	
				<Panel id="amount" styleclass="Transfers_Panel_Components">	
				
				<Label id="HeaderLabel112" styleclass="ACop_LBL_accDetleft">		
									<mba:out value="${notificationDetails.notificationChannel}"/>		
							</Label>		
									
							<Label id="HeaderLabel112" styleclass="ACop_LBL_accDetRightTransfer">		
								<mba:out value="${notificationDetails.notificationAddress}"/>		
							</Label>
							</Panel>
							</mba:forEach>
				</mba:if>	
				<!--  	<mba:if test="${not empty(ValueObject5)}">		
				<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main">		
				
						<mba:forEach items="${ValueObject5}" var="notificationDetails" varStatus="rowCounter" >		
				
						<tRow styleclass="Mails_Table_RowOne" >		
										
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_table">		
									<mba:out value="${notificationDetails.notificationChannel}"/>		
							</Label>		
									
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_table">		
								<mba:out value="${notificationDetails.notificationAddress}"/>		
							</Label>		
									
							</tRow>		
						</mba:forEach>		
					</Table>		
				</mba:if>		
						-->
				<Panel id="line" styleclass="Transfers_Panel_Components">		
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"		
						styleclass="ButtonPaneLBTNSepMid_Style" />
						
				</Panel>		
				
			<mba:authorization/>
	

			<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0"  layout="horizontal" >	
				 <Button id="ModifySearch" name="ModifySearch" type="button" value="Login" bgimagesrc="secondary_action_grey.png"  styleclass="Button_rightGrey_TransferMain">
	                                     	<mba:message key="ContactUs.ModifySearchLbl"/>
									<Events>
									<Event type="click" action="onbackkeypressed"/>
									</Events>
								</Button>	
				<Button id="SubmitTransactionRq" name="SubmitTransactionRq" type="submit"  value="Login"  bgimagesrc="primary_action_blue.png"   styleclass="Button_rightGrey_TransferMainRight">	
					<mba:message  key="ViewRecPmtStopImm.Button.Submit"/>	
				</Button>	
			</Panel>

			<Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="ADHOCBENF" hidden="1" />
			<Input type="text" id="HEADER" name="HEADER" value="Adhoc Transfer" hidden="1" />
			<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />
			<Input type="text" id="Beneficiary" name="Beneficiary" value="<mba:out name="Beneficiary" object="cache"/>" hidden="1" />
			<Input type="text" id="NETWORK_ID" name="NETWORK_ID" value="<mba:out name="NETWORK_ID" object="cache"/>" hidden="1" />
			<Input type="text" id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" value="<mba:out name="CREDIT_ACCOUNT" object="cache"/>" hidden="1" />
			<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />
			<Input type="text" id="BankName" name="BankName" value="<mba:out name="BankName" object="cache"/>" hidden="1" />
			<Input type="text" id="Routing_Num" name="Routing_Num" value="<mba:out name="Routing_Num" object="cache"/>" hidden="1" />
			<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
			<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />
			<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />
	
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
	</Panel>

</Viewcontainer>
