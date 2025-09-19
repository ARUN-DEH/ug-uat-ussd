<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryHomeAdd" layout="vertical" bgimagesrc="fb_login_bg.png" >

<Panel id="BEN_PNLid_mastercanvasHomeModify"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
                                                              

			<%@ include file="AndroidTab_Header.jsp" %>
	
		<!-- Main Lower Panel -->
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
			
				<!-- Quick Links -->
				<%@ include file="AndroidTab_QuickLinks.jsp" %>
             		


				
			<!--  Submenus -->
			
			<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" >
                           
                             <!-- <Image imagesrc="middlepane_bg.png" umeenabled="false" width="100%" height="100%" />  -->
                           
                           
                           <Label styleclass="ACop_LBL_submenuTitle" ><mba:message key="Submenu.AddHomeOther"/></Label>  
                           <mba:set var="BenfAvailable" value="${ValueObject10}"></mba:set>
							<mba:set var="dummyVal" value="TRUE"></mba:set>
                           <mba:choose>
                           <mba:when test="${empty(benefVoList)}">
                           <Label  styleclass="ACop_LBL_submenuAcc1" ><mba:message key="BeneficiaryHomeAdd.NoBeneficiaryFound"/></Label> 
                           
							
							</mba:when>
							<mba:otherwise>

                           <mba:forEach items="${benefVoList}" var="benfList" varStatus="position">  
                           <Panel  id="BEN__PNLid_BANK"   styleclass="ACop_PNL_submenuSP" >
                                  
                                  <Button  id="BEN_BTN_1" name="BEN_BTN_1" type="button" value="details"
                                  anchor="AndroidTab_BeneficaryHomeDetails&amp;position=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN" ></Button>
                                 <!--  <Image  imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  <Label  id="BEN_LBLid_homeModify"  styleclass="ACop_LBL_submenuAcc1" ><mba:out value="${benfList.beneficiaryName}" /></Label>
                                  <Label  id="BEN_LBLid_homeModify1" styleclass="ACop_LBL_submenuAcc2" ><mba:out value="${benfList.beneficiaryNickName}" /></Label>
                                  
                                   <Line  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach>                             
	                      </mba:otherwise>
	                       </mba:choose> 
                           
                           		
		
                           <Label styleclass="ACop_LBL_submenuTitle"><mba:message key="Submenu.IMPS"/></Label>
                       		
                          
                           
                           
                     </Panel>
                     
                     
              <Panel id="AcOpdet_PNL_DetailContainer"   styleclass="ACop_PNL_RightPanel" layout="vertical"  sepspacing="0"  >
				
				<!-- Button Pane -->
				
				<Panel id="AcOpdet_PNL_btnPanel"  styleclass="AcOp_PNL_ButtonPanel" >
				 <!-- Panel for tabs -->
					
					
					<!-- Tab - 1 (Details) -->			
					<!-- <Image  styleclass="Generic_BTN_Image1" imagesrc="tab_unselected.png" umeenabled="false" /> -->
					<Button id="BEN_BTN_homeModifybtn1" name="BEN_BTN_homeModifybtn1" styleclass="Generic_BTN_Button1"  type="button" bgimagesrc="tab_unselected.png" anchor="AndroidTab_ManageBeneDetails&amp;position=<mba:out value="0"/>" ><mba:message key="ManageBeneficary.Button.Details"/></Button>
								
					<!-- Tab - 2 (Add Home Bank Beneficiary) -->
					<!-- <Image styleclass="Generic_BTN_Image2" imagesrc="tab_selected_btn.png" umeenabled="false" /> -->
					<Button id="BEN_BTN_homeModifybtn2" name="BEN_BTN_homeModifybtn2"  styleclass="Generic_BTN_Button2"  type="button" bgimagesrc="tab_selected_btn.png" anchor="AndroidTab_ManageBeneHome"><mba:message key="ManageBeneficary.Button.AddHomeBankBeneficiary"/></Button>
					
					<!-- Tab - 3 (Add Another Bank Beneficiary) -->
					<!-- <Image styleclass="Generic_BTN_Image3" imagesrc="tab_unselected.png" umeenabled="false" /> -->
					<Button id="BEN_BTN_homeModifybtn3" name="BEN_BTN_homeModifybtn3" styleclass="Generic_BTN_Button3"  type="button" bgimagesrc="tab_unselected.png" anchor="AndroidTab_ManageBeneOther"><mba:message key="ManageBeneficary.Button.AddAnotherBankBeneficiary"/></Button>
					
													
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Generic_IMG_Below"/>			
				</Panel>        

				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >


				
					<Panel styleclass="HelpImg_PNL_generic" >
				<mba:Help/>
					</Panel>
					
					<Panel styleclass="BEN_PNL_bgclor" >
						<Label styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryHomeAdd.BeneficiaryDetails"/> </Label>
						
					</Panel>	
					
					
					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAdd.BeneficiaryName"/> </Label>
						<Input id="BNF_NAME" name="BNF_NAME" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAdd.NickName"/> </Label>
						<Input id="BNF_NICK_NAME" name="BNF_NICK_NAME" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAdd.AccountNumber"/> </Label>
						<Input id="BNF_ACCT_NUMBER" name="BNF_ACCT_NUMBER" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
	
				<mba:if test="${USERTYPE eq '2'}">				
					<Panel styleclass="TwoColumn_LBL_generic" >
					
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAdd.AccessType"/></Label>
						<Select id="BNF_ACCESS_TYPE" name="BNF_ACCESS_TYPE" styleclass="Transfers_Dropdown_TransferBig"   viewmode="picker">
							<mba:forEach items="${ACCESSTYPE}" var="cocd">							
							<Option value="${cocd.code}" ><mba:out value="${cocd.description}" /></Option>
							</mba:forEach>
						</Select>
					</Panel>
					</mba:if>	
					
					
					<Panel styleclass="TwoColumn_LBL_generic" >

						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAdd.BrackIdentifier"/> </Label>

						<Input id="Routing_Num" name="Routing_Num" type="text"  placeholder="" styleclass="BL_INP_inputTop" />

					</Panel>
					
				
					
					<Panel styleclass="BEN_PNL_bgclor" >
						<Label styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryHomeAdd.ConfirmationDetailsVia"/></Label>
						
					</Panel>	
					
 					
 					
 					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="BEN_LBL_accDetleftBold"   ><mba:message key="BeneficiaryHomeAdd.Channel"/></Label>
						<Label styleclass="BEN_LBL_accDetrightBold"   ><mba:message key="BeneficiaryHomeAdd.Address"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL1" name="NOTIFICATION_CHANNEL1" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS1" name="NOTIFICATION_ADDRESS1" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
					
							<Select id="NOTIFICATION_CHANNEL2" name="NOTIFICATION_CHANNEL2" styleclass="BENCont_INP_Select"  viewmode="picker">
								<Option selected="1" value="">Select</Option>
								<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
							</Select>
							<Input id="NOTIFICATION_ADDRESS2" name="NOTIFICATION_ADDRESS2" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL3" name="NOTIFICATION_CHANNEL3" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS3" name="NOTIFICATION_ADDRESS3" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
						</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL4" name="NOTIFICATION_CHANNEL4" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS4" name="NOTIFICATION_ADDRESS4" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL5" name="NOTIFICATION_CHANNEL5" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS5" name="NOTIFICATION_ADDRESS5" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL6" name="NOTIFICATION_CHANNEL6" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS6" name="NOTIFICATION_ADDRESS6" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
 					
					
					
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 	
					
					
						
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="CancelRq" name="CancelRq" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_ManageBeneHome" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="BeneficiaryHomeAdd.Button.Reset"/>
						</Button>
						
						<Button id="ContinueRq" name="ContinueRq" type="submit" value="ContinueRq" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="BeneficiaryHomeAdd.Button.Continue"/>
						</Button>
					
					</Panel>
						
					
				</Panel>
			</Panel>
		</Panel>
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
	</Panel>			
				
		
</Viewcontainer>


	
	
