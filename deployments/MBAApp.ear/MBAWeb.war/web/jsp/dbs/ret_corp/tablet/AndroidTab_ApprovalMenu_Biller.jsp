<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ApprovalMenu_Biller" layout="vertical" bgimagesrc="fb_login_bg.png">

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
				            		 	<Button id="FT" name="FT" type="button" value="FT" anchor="AndroidTab_ApprovalsFtPmt&amp;TransactionType=XFR&amp;CLICKED=FTAPP&amp;menuId=CAPPQ" styleclass="ACop_PNL_submenuBTN11" ></Button>
				           	 			</mba:when>
				            			<mba:otherwise>
				            		 	<Button id="FT" name="FT" type="button" value="FT" anchor="AndroidTab_ApprovalsFtPmt&amp;TransactionType=XFR&amp;CLICKED=FTAPP&amp;menuId=CAPPQ" styleclass="ACop_PNL_submenuBTN" ></Button>
				            			</mba:otherwise>
				           	 		</mba:choose>   
                          	<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" ><mba:message key="Approval.Button.Txn"/> (<mba:out name="approvalsCountT" object="cache" scope="session"/>)</Label>
                            <Line id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />             
                           </Panel>
                           
                         
                             
                           <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP" >
                                  
                                  <mba:choose>
										<mba:when test="${CLICKED eq 'BILLAPP'}">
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

			
                                 <Panel id="header" styleclass="heading_new"  >
                              <Label id="label1" styleclass="labelHeading">Registered Biller</Label>
                        </Panel> 
              


				<!-- Right Panel bottom -->
				<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style_new">

					<Panel styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>

		<mba:choose>
				<mba:when test="${not empty(ERROR_MESSAGE)}">
						<Panel styleclass="labelHeading1" >                                                                
				               <Label id="successMsg"  halign="center"  styleclass="Successlabel"   >
				                              <mba:out name="ERROR_MESSAGE" object="cache"/>
				               </Label>                                                                
						</Panel>
				</mba:when>

			<mba:otherwise>
			
				<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main_New">

						<tHeader styleclass="AcopminiStmt_TBL_tHeader" >
				
							
							<Label id="HeaderLabel112" styleclass="LBL_tHeaderLblFirst_new" valign="middle">
								<mba:message key="Approvals.Display.BillerId"/>
							</Label>
							
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="Approvals.Display.Billername"/>
							</Label>
							
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl3">
								<mba:message key="Approvals.Display.BNickname"/>
							</Label>
							
						</tHeader>


					<mba:forEach items="${REGBILLTXNS}" var="txn" varStatus="position">
					<mba:if test="${txn.approvalStatus eq 'PMA'}">
						<tRow styleclass="Mails_Table_RowOne" onclick="AndroidTab_RegisteredBillerDetails&amp;txnIndex=<mba:out value="${position.index}"/>">						
												
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew" >
								<mba:out value="${txn.subscriptionId}"/>
							</Label>
							
							
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew"
								>
								<mba:out value="${txn.billerName}"/>
							</Label>
							
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew"
								>
								<mba:out value="${txn.billerNickname}"/>
							</Label>
							
						</tRow>
						</mba:if>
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
