<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_Initiate_RDC_Transfer" layout="vertical" bgimagesrc="fb_login_bg.png">

 <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
             

<%@ include file="AndroidTab_Header.jsp" %>

	<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
            <!-- Quick Links -->
            


		 <%@ include file="AndroidTab_QuickLinks.jsp" %>  

			<!-- Submenus -->
	    <Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">
                           
                             <!-- <Image imagesrc="middlepane_bg.png" umeenabled="false" width="100%" height="100%" />  -->
                           
                          <Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP_Main"   ><!--
                                  
                                  <Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_Initiate_RDC_TransferUpdate" ></Button>
                                 <Image imagesrc="unselected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> 
                                  
                                  
                                  --><Label  styleclass="ACop_LBL_submenuTitle" >	<mba:message key="RDC.DepositAccounts" /> </Label>
                                 
                                 
                           </Panel>
                           <Image imagesrc="blue_seperator.png" umeenabled="false" width="100%" valign="bottom" />
                              
                           
                            <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
                           			<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
                                 
				            		 	<mba:choose>
										<mba:when test="${position.index eq '0'}">
										<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"
											anchor="AndroidTab_Initiate_RDC_TransferUpdate&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>"  styleclass="ACop_PNL_submenuBTN11">
											<mba:out value="${accounts.accountNumber}"/>-<mba:out value="${accounts.accountNickName}" />
										</Button>
										</mba:when>
										<mba:otherwise>
										<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"
											anchor="AndroidTab_Initiate_RDC_TransferUpdate&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>"  styleclass="ACop_PNL_submenuBTN">
											<mba:out value="${accounts.accountNumber}"/>-<mba:out value="${accounts.accountNickName}" />
										</Button>
										</mba:otherwise>
										</mba:choose>
				           	 			
										<Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
									</Panel>
									</mba:forEach>
						 </Panel>			
									 
			<!-- Right Panel Top -->
			<Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				<!-- Button Panel -->

				<Panel id="AcTransfer_PNL_btnPanel" layout="Horizontal" sepspacing="1" bgimagesrc="tab_unselected.png"
				styleclass="ButtonPaneL_Style"  >
				
					
					
					
					 <mba:choose>
             <mba:when test="${CLICKED eq 'RDC'}">
						<Button id="BtnDepositCheck" name="BtnDepositCheck" anchor="AndroidTab_Initiate_RDC_TransferUpdate" styleclass="ButtonPaneLBTN_Style11" type="button">
						<mba:message key="RDC.DepositCheque" />
					</Button>

					  </mba:when>
                        
                           <mba:otherwise>
                           
                           <Button id="BtnDepositCheck" name="BtnDepositCheck" anchor="AndroidTab_Initiate_RDC_TransferUpdate" styleclass="ButtonPaneLBTN_Style1" type="button">
						<mba:message key="RDC.DepositCheque" />
					</Button>
                           </mba:otherwise>
					</mba:choose>

					<Button id="BtnViewDepositCheck" name="BtnViewDepositCheck" styleclass="ButtonPaneLBTN_Style1" type="button"
						anchor="AndroidTab_ViewChequeList_RDC_Transfer">
							<mba:message key="RDC.ViewCheckStatus" />
						</Button>

					


				
				</Panel>

				<!-- <Line styleclass="ACop_LINE_line" linecolor="#0000ff" width="100%" 
					/> -->

				<!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
				
				

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
				</Panel>
					
					<mba:choose>
	<mba:when test="${empty(ERROR_MESSAGE)}">

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="RDC.Deposit" /></Label>






						<Label  id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}"/>-<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNickName}" />
						
					
						</Label>


					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="RDC.Amount" />
						</Label>
						
						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number"  placeholder="0.0" styleclass="BP_Text_right_TransferSmall" />
						
						
					<!-- 	<Label styleclass="Payment_right_Lable" >				
							USD
						</Label> -->

					</Panel>

									

                    <Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="PaymentSingle.CurrLabel"/>
						</Label>

						<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
							 <mba:forEach items="${CRN}" var="cocd" >                
				                <Option value="<mba:out value="${cocd.code}"/>"
				            
				    	        
				    	        <mba:if test="${cocd.code == PRPM_DATA['HOME_CUR_CODE']}">
										selected="1"
									</mba:if>
									>	
				    	        <mba:out value="${cocd.code}"/>
				    	        </Option>
				        	</mba:forEach>   
						</Select>

					</Panel>


					
					



	<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft" >
								<mba:message key="RDC.CaptureCheckImages" />
						</Label>
						
					
					</Panel>
					
				
					
<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="TransferRq1" name="TransferRq1" type="button" bgimagesrc="secondary_action_grey.png" value="Login"
							
							styleclass="Button_rightGrey_TransferMain">
								<mba:message key="RDC.FrontofChequeImg" />
						</Button>
						<Button id="TransferRq2" name="TransferRq2" type="button" value="Login" bgimagesrc="primary_action_blue.png"
							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="RDC.BackofChequeImg" />
						</Button>
					</Panel>
					
					
					
			<Panel id="buttons" styleclass="RDC_ImagePanel" 
						sepspacing="0" layout="horizontal" >
						 <Image id="Front_Image" name="Front_Image" styleclass="RDC_frontImage" />
						 <Image id="Back_Image" name="Back_Image" styleclass="RDC_BackImage" />
					</Panel>
							
					
					
					
					
					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="reset" name="reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login"
							anchor="AndroidTab_Dashboard" 
							styleclass="Button_rightGrey_TransferMain">
								<mba:message key="RDC.CancelBtn" />
						</Button>
						<Button id="BtnContinue" name="BtnContinue" type="submit" value="Login" bgimagesrc="primary_action_blue.png"
							anchor="TestPage10" 
							 styleclass="Button_rightGrey_TransferMainRight">
								<mba:message key="RDC.ContinueBtn" />
						</Button>
					</Panel>
					</mba:when>
				<mba:otherwise>
		
		
		                       <Panel styleclass="Transfers_Panel_Components" layout="horizontal" >
								  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  >${ERROR_MESSAGE}</Label>
								</Panel>
		
				
				</mba:otherwise>
				</mba:choose>
					
				</Panel>
			</Panel>

		</Panel>
	</Panel>
	
	
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:fpmtc property="IMG_URL" fileName="mBanking.properties"/>
	
	<mba:mbparam/>
</Viewcontainer>