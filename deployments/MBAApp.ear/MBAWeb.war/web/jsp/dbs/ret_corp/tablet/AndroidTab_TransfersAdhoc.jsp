<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_TransfersAdhoc" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
             
             
         <%@ include file="AndroidTab_Header.jsp" %>


		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
            <!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>  
		

			<!-- Submenus -->
			        <Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">
                           
                             <!-- <Image imagesrc="middlepane_bg.png" umeenabled="false" width="100%" height="100%" />  -->
                           
                          	<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP_Main"   >
                                  
                                  <Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_TransfersAdhocDetail" ></Button>
                                 <Image imagesrc="unselected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> 
                                  <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="TransferSingle.HeaderLabel.Account"/></Label>
                               
                                 
                           		</Panel>
                           <Image imagesrc="blue_seperator.png" umeenabled="false" width="100%" valign="bottom" />
                              
                           
	                            <mba:forEach items="${XFRACCOUNTS}" var="accounts" varStatus="position">
	                           			<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
	                                 
					            		 
					            		 	<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"
													anchor="AndroidTab_TransfersSingle&amp;TXN_TYPE=XFR&amp;CREDIT_ACCOUNT=0&amp;menuId=SLFT&amp;CLICKED=TXN&amp;DUMMY_TXN_TYPE=XFR_TRANSFER" styleclass="ACop_PNL_submenuBTN">
												<mba:out value="${accounts.accountNickName}"/>-<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>-Self
											</Button>
					            		
											
											<Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
										</Panel>
								</mba:forEach>
											
							<mba:if test="${not empty(benefVoList)}">
										<mba:forEach items="${benefVoList}" var="benf" varStatus="position">
											<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
											<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"
												anchor="AndroidTab_TransfersBeneficiary&amp;TXN_TYPE=PMT&amp;CREDIT_ACCOUNT=0&amp;menuId=TPFT&amp;CLICKED=TXN"  styleclass="ACop_PNL_submenuBTN">
												<mba:out value="${benf.beneficiaryAccountNumber}"/>-<mba:out value="${benf.beneficiaryAccountNumber}" entity="ACCOUNTID"/>-Beneficiary
											</Button>
										
										<Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
											</Panel>
									</mba:forEach>
							</mba:if>
							
							<mba:if test="${not empty(ValueObject4)}">				           
				          <mba:forEach items="${CC_ACCOUNTS}" var="ccSummary" varStatus="position">				          
                           <Panel id="AcOpDetail__PNL_cc"  styleclass="ACop_PNL_submenuSP"  >  
				            		 	<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"  anchor="AndroidTab_TransfersCC&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;menuId=CCPY&amp;CLICKED=TXN"  styleclass="ACop_PNL_submenuBTN">

											Credit Card-<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>
											
										</Button>                                     
                                  <Line   styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />                                  
                           </Panel>                           
                           </mba:forEach>                           
                           </mba:if>
						
								<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP_Main"   >
                                  
	                                  <Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_TransfersAdhoc&amp;menuId=ADPAY&amp;CP_TYPE=H&amp;TXN_TYPE=PMT&amp;DUMMY_TXN_TYPE=PMT_TRANSFER" ></Button>
	                                 <Image imagesrc="unselected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> 
	                                  <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="TransferSingle.HeaderLabel.Adhoc"/></Label>
	                                 
	                                   <Line     styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           		</Panel>
                                
                 				<Image imagesrc="blue_seperator.png" umeenabled="false" width="100%" valign="bottom" />
                         
                       </Panel>   
                       
                       	<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				
              		
              	
              	<Panel id="AcTransfer_PNL_btnPanel" styleclass="ButtonPaneL_Style1"  sepspacing="0">
                                         <Label styleclass="ACop_LBL_leftblack"><mba:message key="TransfersAdhoc.BeneficiaryDetails"/></Label>

                                  
                           </Panel>
                         
			
                <Panel id="AcTransfer_PNL_Workflow" styleclass="RightMainPaneL_Style" layout="vertical"  vscrollable="true" >
                         
                     	
            
           				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
								<mba:Help/>
						</Panel>

				
						<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft">From</Label>
								<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
									<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position"> 
									<Option value="<mba:out value="${position.index}"/>"
										<mba:if test="${position.index==0}">
										selected="1"
										</mba:if> 
										><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>
									</mba:forEach> 
								</Select>
						</Panel>
					
						<Panel id="benfPanel" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft">
								<mba:message key="TransfersAdhoc.BeneficiaryName"/> 
							</Label>
							<Input id="Beneficiary" name="Beneficiary" type="text" styleclass="BP_Text_right_Transfer" />
						</Panel>
					
					
					
						<Panel id="acNoPanel" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft">
								<mba:message key="TransfersAdhoc.BeneficiaryAcNumber"/> 
							</Label>
							<Input id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" type="text" styleclass="BP_Text_right_Transfer" />
	
						</Panel>

					
						<Panel id="nwTypePanel" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft"><mba:message key="AdhocTransfer.NetworkLabel"/></Label>
								<Select id="NETWORK_ID" name="NETWORK_ID" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
									<mba:forEach items="${ValueObject2}" var="cocd" varStatus="position"> 
									<Option value="<mba:out value="${cocd.code}"/>"
										<mba:if test="${position.index==0}">
										selected="1"
										</mba:if> 
										><mba:out value="${cocd.description}" /></Option>
									</mba:forEach> 
								</Select>
						</Panel>					
					
				
						
						<Panel id="line" styleclass="Transfers_Panel_Components">
							<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
								styleclass="ButtonPaneLBTNSepMid_Style" />
	
						</Panel>
				
					
								
						<Panel   id="buttons"  styleclass="Transfers_Panel_Components"    sepspacing="0"    layout="horizontal">
							<Button   id="Reset"   name="Reset"   type="submit"  value="Login"  anchor="AndroidTab_TransfersAdhoc"   bgimagesrc="secondary_action_grey.png"  styleclass="Button_rightGrey_TransferMain">
								<mba:message key="TransfersAdhoc.BeneficiaryReset"/> 
							</Button>
							<Button  id="getBank"   name="getBank"  type="submit"  value="Login"  bgimagesrc="primary_action_blue.png"   styleclass="Button_rightGrey_TransferMainRight">
								<mba:message key="TransfersAdhoc.BeneficiaryContinue"/> 
							</Button>
						</Panel>
					</Panel>
				   </Panel>
				</Panel>
			</Panel>
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
			<mba:mbparam />
		</Viewcontainer>
				
				

					


					
