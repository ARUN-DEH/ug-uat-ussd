<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_TransfersViewRecurringDetail"  layout="vertical"  bgimagesrc="fb_login_bg.png"  sepspacing="0"  pagetype="update">
	 <!-- Right Panel bottom -->

				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

				

					<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main_New"
						vscrollable="true">
				<tHeader  styleclass="AcopminiStmt_TBL_tHeader">
					<Label id="HeaderLabel112" styleclass="LBL_tHeaderLblFirst_new" valign="middle">
								
					</Label>
					<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_tHeaderLbl1">
 
						<mba:message  key="TransferSingle.ReferenceId"/>

					</Label>

					<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_tHeaderLbl1">

						<mba:message key="TransferSingle.DateLabel"/>

					</Label>

					<Label  id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_tHeaderLbl1">

						<mba:message key="TransferSingle.AmtLabel"/>

					</Label>

					<Label  id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_tHeaderLbl1">

						<mba:message  key="TransferSingle.StatusLabel"/>

					</Label>

				</tHeader>

				<mba:forEach items="${TXNDETAIL}" var="transferList" varStatus="position" >

				<tRow  styleclass="Mails_Table_RowOne" >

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
							<mba:out  value="${transferList.referenceId}"/>

						</Label>


					<Label id="HeaderLabel112"  styleclass="Transfer_label_right_table">

						<mba:out  value="${transferList.transactionDate}"/>

					</Label>

					<Label  id="HeaderLabel112"  styleclass="Transfer_label_right_DataSubject">

						<mba:out  value="${transferList.totalAmount}"/>

					</Label>

					<Label  id="HeaderLabel112"  styleclass="Transfer_label_right_DataSubject">

						<mba:out  value="${transferList.transactionStatusDescription}"/>

					</Label>	

				</tRow>

				</mba:forEach>

			</Table>
			
			<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>

				<Panel id="buttons"  sepspacing="0"  layout="horizontal"  styleclass="Transfers_Panel_Components">
				
				<Button id="EditView"  type="button" 	name="EditView" value="Login" 	styleclass="Button_rightGrey_TransferMainnew"  anchor="#EditViewRec"  bgimagesrc="primary_action_blue.png">
							<mba:message  key="ViewSinglePmt.Button.Edit" />
				</Button>
				
						
				          
				             
						<Button  id="StopCompleteRecTf"  type="button" name="StopCompleteRecTf" value="Login"  anchor="#AlertStopC"  styleclass="Button_rightGrey_TransferMainRightnew"  bgimagesrc="primary_action_blue.png" >
							<mba:message key="ViewSinglePmt.Button.StopComp" />
						</Button>
						 
						  	
				       <Button id="StopISingle" type="button" value="Login" name="StopISingle"
							anchor="#AlertStopI" styleclass="Button_rightGrey_TransferMainRightnew" bgimagesrc="primary_action_blue.png" >
							<mba:message  key="ViewSinglePmt.Button.StopImm" />						
						</Button>
						 
						  			
				     			     		
					
					</Panel>
					
					<Alert id="EditViewRec"  styleclass="alertStyle" >
						
							 <Button  id="EditViewRecYes"  name="EditViewRecYes"  type="submit"  value="Login"  styleclass="AlertButton1">Yes</Button>                    
					
					         <Button  id="EditViewRecNo"  name="EditViewRecNo"  styleclass="AlertButton2">No</Button>                    
					
				       </Alert>	
				       
				       <Alert  id="AlertStopC"   message="<mba:message key="ViewSingleTransfer.Alert.StopComp" />"  styleclass="alertStyle" >                    
				              
				              <Button id="StopCompleteRecTfYes"  name="StopCompleteRecTfYes"  type="submit"  value="Login"  styleclass="AlertButton1">Yes</Button>                    
				            
				              <Button  id="StopCompleteRecTfNo"  name="StopCompleteRecTfNo"  styleclass="AlertButton2">No</Button>                    
				     		
				     		</Alert>
				     		
				     			<Alert  id="AlertStopI"   message="<mba:message  key="ViewSingleTransfer.Alert.StopImm" />"   styleclass="alertStyle" >                    
				              
				              <Button  id="StopImmRecTfYes"  name="StopImmRecTfYes"  type="submit"  value="Login"  styleclass="AlertButton1">Yes</Button>                    
				            
				              <Button  id="StopImmRecTfNo"  name="StopImmRecTfNo"  styleclass="AlertButton2">No</Button>                    
				     		
				     		</Alert>
					
					<Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />  
				<Input type="text" id="FrequencyType" name="FrequencyType" value="R" hidden="1" />
				<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" /> 
				
				

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam/>

	</Panel>

</Viewcontainer>

