<%@ include file="CommonInclude.jsp" %>
	<Viewcontainer id="AndroidTab_TransfersViewSingleCCDetail" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">

						<mba:Help/>

				</Panel>
				
				<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main_New" vscrollable="true">
				<tHeader styleclass="AcopminiStmt_TBL_tHeader">					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >															</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="TransferSingle.ReferenceId"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="TransferSingle.DateLabel"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="TransferSingle.AmtLabel"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="TransferSingle.StatusLabel"/>
					</Label>
				</tHeader>
				<mba:forEach items="${TXNDETAIL}" var="transferList" varStatus="position" >
				<tRow styleclass="Mails_Table_RowOne" >
				<Panel id="OptionsOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
				<Input type="radio" id="position" name="position"  value="${position.index}|${TXNDETAIL[position.index].transactionStatus}"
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
							<mba:out value="${transferList.referenceId}"/>
						</Label>
						</Panel>
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
						<mba:out value="${transferList.transactionDate}"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
						<mba:out value="${transferList.totalAmount}"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
						<mba:out value="${transferList.transactionStatusDescription}"/>
					</Label>	
				</tRow>
				</mba:forEach>
			</Table>
			
			<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>
				
					
					<Panel id="buttons" sepspacing="0" layout="horizontal" styleclass="Transfers_Panel_Components">
				
							<Button id="EditViewSingleCC" name="EditViewSingleCC" type="button" value="Login" 	styleclass="Button_rightGrey_TransferMain" anchor="#EditViewSingleCC"  bgimagesrc="primary_action_blue.png">
										<mba:message key="ViewSinglePmt.Button.Edit" />
							</Button>
							<Button id="StopViewSingleCC" name="StopViewSingleCC" type="button" value="Login" anchor="#AlertStopSingleCC" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png" >
										<mba:message key="ViewSinglePmt.Button.Stop" />
							</Button>
								
				</Panel>	
					
						<Alert id="EditViewSingleCC"  styleclass="alertStyle" >
						
							 <Button id="EditViewSingleCCYes" name="EditViewSingleCCYes" type="submit" value="Login" styleclass="AlertButton1">Yes</Button>                    
					
					         <Button id="EditViewSingleCCNo"  name="EditViewSingleCCNo" styleclass="AlertButton2">No</Button>                    
					
				        </Alert>
				       
				       	<Alert id="AlertStopSingleCC"  message="<mba:message key="ViewSinglePmt.Alert.Stop" />" styleclass="alertStyle" >                    
				              
				              <Button id="StopSingleCCYes" name="StopSingleCCYes" type="submit" value="Login" styleclass="AlertButton1">Yes</Button>                    
				            
				              <Button id="StopSingleCCNo" name="StopSingleCCNo" styleclass="AlertButton2">No</Button>                    
				     		
				     	</Alert>
					
					
					<Input type="text" id="FrequencyType" name="FrequencyType" value="O" hidden="1" />					<Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />				<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />
				
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>

</Viewcontainer>
