<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_RecurringPaymentsList" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

				<Panel id="AcTransfer_PNL_Workflow" layout="vertical" vscrollable="true" styleclass="RightMainPaneL_Style">
				
							
				        <Panel id="help" styleclass="Transfers_Panel_Components_Help">
							<mba:Help/>
						</Panel>
						
					<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main_New"
						vscrollable="true">

						<tHeader styleclass="AcopminiStmt_TBL_tHeader">

							<Label id="HeaderLabel112" styleclass="LBL_tHeaderLblFirst_new" valign="middle">
								
							</Label>
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="ViewRecPmt.RefIdlabel" />
							</Label>
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="ViewRecPmt.Fromlabel" />
							</Label>
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="ViewRecPmt.Tolabel" />
							</Label>
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="ViewRecPmt.Datelabel" />
							</Label>
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="ViewRecPmt.Amtlabel" />
							</Label>
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="ViewRecPmt.Statuslabel" />
							</Label>

						</tHeader>


					<mba:forEach items="${ValueObject3}" var="payment" varStatus="position">
						<tRow  styleclass="Mails_Table_RowOne"  >
							
								<Input type="radio" id="position" name="position" value="${position.index}|${ValueObject3[position.index].transactionStatus}"
									<mba:choose>
										<mba:when test="${position.index eq '0'}">
											checked="1" 
										</mba:when>
										<mba:otherwise>
										checked="0"
										</mba:otherwise>
									</mba:choose>
									styleclass="Transfer_label_right_table_Inbox" />
								<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
									<mba:choose>
										<mba:when test="${payment.hostReferenceNumber ne ''}">
											<mba:out value="${payment.hostReferenceNumber}" />
										</mba:when>
										<mba:otherwise>
											<mba:out value="${payment.referenceId}"/>
										</mba:otherwise>
									</mba:choose>
									
								</Label>
							




							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
								<mba:out name="FROM_ACCOUNT" object="cache" entity="ACCOUNTID"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
								<mba:out value="${BILLER_LIST_DETAILS[CREDIT_ACCOUNT].billerNickName}" />
							</Label>
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
								<mba:out value="${payment.transactionDate}"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
								<mba:out value="${payment.totalAmount}"/> <mba:out value="${payment.transactionCurrency}"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
								<mba:out value="${payment.transactionStatusDescription}"/>
							</Label>
						</tRow>
					</mba:forEach>
						
					</Table>
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>

	
					<Panel id="buttons" sepspacing="0" layout="horizontal"
						styleclass="Transfers_Panel_Components">
						<Button id="EditView" type="button" 
							value="Login" 
							styleclass="Button_rightGrey_TransferMainnew" anchor="#EditViewRec" bgimagesrc="primary_action_blue.png">
							<mba:message key="ViewRecPmt.Button.Edit" />
						</Button>				       
				       
						<Button id="StopCSingle" type="button" value="Login"
							anchor="#AlertStopC" styleclass="Button_rightGrey_TransferMainRightnew" bgimagesrc="primary_action_blue.png" >
							<mba:message key="ViewRecPmt.Button.StopComp" />
						</Button>
						 
				       <Button id="StopISingle" type="button" value="Login"
							anchor="#AlertStopI" styleclass="Button_rightGrey_TransferMainRightnew" bgimagesrc="primary_action_blue.png" >
							<mba:message key="ViewRecPmt.Button.StopImm" />
						</Button>
						 	
					</Panel>	
					
					<Alert id="EditViewRec" styleclass="alertStyle" >						                    
				              <Button id="EditViewRecYes" name="EditViewRecYes" type="submit" value="Login" styleclass="AlertButton1">Yes</Button>                    
				              <Button id="EditViewRecNo"  name="EditViewRecNo" styleclass="AlertButton2">No</Button>                    
				       </Alert>	
				       
				       	<Alert id="AlertStopC"  message="<mba:message key="ViewRecPmt.Alert.StopComp" />" styleclass="alertStyle" >                    
				              <Button id="StopCompltYes" name="StopCompltYes" type="submit" value="Login" styleclass="AlertButton1">Yes</Button>                    
				              <Button id="StopCompltNo" name="StopCompltNo" styleclass="AlertButton2">No</Button>                    
				       </Alert>
				       
				       <Alert id="AlertStopI"  message="<mba:message key="ViewRecPmt.Alert.StopImm" />" styleclass="alertStyle" >                    
				              <Button id="StopImmYes" name="StopImmYes" type="submit" value="Login" styleclass="AlertButton1">Yes</Button>                    
				              <Button id="StopImmNo" name="StopImmNo" styleclass="AlertButton2">No</Button>                    
				       </Alert>
					
					<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />
					<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />
					<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />
					<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />
					<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />				
				    <Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />                          
					<Input type="text" id="FrequencyType" name="FrequencyType" value="R" hidden="1" />
				</Panel>
				
		
			
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />		
	
</Viewcontainer>