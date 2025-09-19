<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_TransactionApprovals" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              <%@ include file="AndroidTab_Header.jsp" %>
              
		<!-- Main Lower Panel -->
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
			
			<!-- Quick Links -->
			<%@ include file="AndroidTab_QuickLinks.jsp" %>
		
		 <Panel id="Payment_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" >
			                <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"   >
                                  
                                  <mba:choose>
										<mba:when test="${CLICKED eq 'FTAPP' or CLICKED eq 'PMTAPP'}">
				            		 	<Button id="FT" name="FT" type="button" value="FT" anchor="AndroidTab_Approvals&amp;TransactionType=XFR&amp;CLICKED=FTAPP&amp;menuId=CAPPQ" styleclass="ACop_PNL_submenuBTN11" ></Button>
				           	 			</mba:when>
				            			<mba:otherwise>
				            		 	<Button id="FT" name="FT" type="button" value="FT" anchor="AndroidTab_Approvals&amp;TransactionType=XFR&amp;CLICKED=FTAPP&amp;menuId=CAPPQ" styleclass="ACop_PNL_submenuBTN" ></Button>
				            			</mba:otherwise>
				           	 		</mba:choose>   
                          	<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" ><mba:message key="Approval.Button.Txn"/> (<mba:out name="approvalsCountT" object="cache" scope="session"/>)</Label>
                            <Line id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />             
                           </Panel>
                           
                         
                             
                           <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP" >
                                  
                                  <mba:choose>
										<mba:when test="${CLICKED eq 'BILLAPP' }">
				            		 	<Button id="FT" name="FT" type="button" value="FT" anchor="AndroidTab_BillerApproval&amp;CLICKED=BILLAPP&amp;menuId=CAPPQ" styleclass="ACop_PNL_submenuBTN11" ></Button>
				           	 			</mba:when>
				            			<mba:otherwise>
				            		 	<Button id="FT" name="FT" type="button" value="FT" anchor="AndroidTab_BillerApproval&amp;CLICKED=BILLAPP&amp;menuId=CAPPQ" styleclass="ACop_PNL_submenuBTN" ></Button>
				            			</mba:otherwise>
				           	 		</mba:choose>   
                          	<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" ><mba:message key="Approval.Button.Biller"/> (<mba:out name="approvalsCountR" object="cache" scope="session"/>)</Label>
                          	 <Line id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
                           </Panel>
                           
                           <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"  >
                                  
                                 <mba:choose>
										<mba:when test="${CLICKED eq 'BENFAPP'}">
				            		 	<Button id="FT" name="FT" type="button" value="FT" anchor="AndroidTab_CptyApproval&amp;CLICKED=BENFAPP&amp;menuId=CAPPQ" styleclass="ACop_PNL_submenuBTN11" ></Button>
				           	 			</mba:when>
				            			<mba:otherwise>
				            		 	<Button id="FT" name="FT" type="button" value="FT" anchor="AndroidTab_CptyApproval&amp;CLICKED=BENFAPP&amp;menuId=CAPPQ" styleclass="ACop_PNL_submenuBTN" ></Button>
				            			</mba:otherwise>
				           	 		</mba:choose>   
                          	<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" ><mba:message key="Approval.Button.Benf"/> (<mba:out name="approvalsCountC" object="cache" scope="session"/>)</Label>
                          	 <Line id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
                           </Panel>
                                                    
                                
                         <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
             </Panel>
			
			<!-- Right Panel Top -->
			<Panel id="AcMails_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				<!-- Button Panel -->

				<Panel id="AcMails_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >
					<!-- Panel for tabs -->
					
					
					<mba:choose>
					<mba:when test="${CLICKED eq 'FTAPP' or CLICKED eq 'FT'}">
					<Image styleclass="Generic_BTN_Image1" imagesrc="tab_selected_btn.png" umeenabled="false" />
					<Button id="FundTransfer" name="FundTransfer"  styleclass="ButtonPaneLBTN_Style11"  type="button" anchor="AndroidTab_Approvals_FT&amp;TransactionType=XFR&amp;CLICKED=FT&amp;TabValue=FT" >
						<mba:message key="Approvals.Button.FT"/>						
					</Button>
					
					<Image styleclass="Generic_BTN_Image2" imagesrc="tab_unselected.png" umeenabled="false" />
					<Button id="Payment" name="Payment" styleclass="ButtonPaneLBTN_Style2"  type="button" anchor="AndroidTab_Approvals_Pmt&amp;TransactionType=PMT&amp;CLICKED=PMT&amp;TabValue=PMT">
						<mba:message key="Approvals.Button.Payment"/>						
					</Button>	
					</mba:when>
					<mba:otherwise>
					<Image styleclass="Generic_BTN_Image1" imagesrc="tab_selected_btn.png" umeenabled="false" />
					<Button id="FundTransfer" name="FundTransfer"  styleclass="ButtonPaneLBTN_Style1"  type="button" anchor="AndroidTab_Approvals_FT&amp;TransactionType=XFR&amp;CLICKED=FT&amp;TabValue=FT" >
						<mba:message key="Approvals.Button.FT"/>						
					</Button>
					
					<Image styleclass="Generic_BTN_Image2" imagesrc="tab_unselected.png" umeenabled="false" />
					<Button id="Payment" name="Payment" styleclass="ButtonPaneLBTN_Style21"  type="button" anchor="AndroidTab_Approvals_Pmt&amp;TransactionType=PMT&amp;CLICKED=PMT&amp;TabValue=PMT">
						<mba:message key="Approvals.Button.Payment"/>						
					</Button>
					</mba:otherwise>
					</mba:choose>
							
											
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Generic_IMG_Below"/>	
				</Panel>

				

				<!-- Right Panel bottom -->
				<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style_new">
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
				</Panel>
			<mba:choose>
				<mba:when test="${empty(APPROVALTXNS)}">
						<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
							<mba:out name="SUCCESS_MESSAGE" object="cache"/>
						</Label>
				</mba:when>

			<mba:otherwise>
				<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main_New">

						<tHeader styleclass="AcopminiStmt_TBL_tHeader" >
														
							<Label id="HeaderLabel112" styleclass="LBL_tHeaderLblFirst_new" valign="middle">
							<mba:message key="Approvals.Display.RefId"/>
							</Label>
							
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="Approvals.Display.Date"/>
							</Label>
							
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl3">
								<mba:message key="Approvals.Display.Amt"/>
							</Label>
						</tHeader>


					<mba:forEach items="${APPROVALTXNS}" var="txn" varStatus="position">
						<tRow styleclass="Mails_Table_RowOne" onclick="AndroidTab_TransactionDetails&amp;txnIndex=<mba:out value="${position.index}"/>">						
												
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew" >
								<mba:out value="${txn.refId}"/>
							</Label>
							
							
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew"
								>
								<mba:out value="${txn.txnDate}"/>
							</Label>
							
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew"
								>
								<mba:out value="${txn.amount}"/>
							</Label>
							
						</tRow>
				</mba:forEach>
						
					</Table>					
			</mba:otherwise>
			</mba:choose>
					
				</Panel>
			</Panel>

		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
