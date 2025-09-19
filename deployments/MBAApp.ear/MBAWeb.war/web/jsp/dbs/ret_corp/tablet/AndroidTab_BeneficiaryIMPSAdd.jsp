<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryIMPSAdd" layout="vertical" bgimagesrc="fb_login_bg.png">


<Panel id="BEN_PNLid_mastercanvasHomeModify"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
            	<%@ include file="AndroidTab_Header.jsp" %>

	
		<!-- Main Lower Panel -->
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
			
				<!-- Quick Links -->
			    <%@ include file="AndroidTab_QuickLinks.jsp" %>


				
			<!--  Submenus -->
			
			 <%@ include file="AndroidTab_BeneficiarySubMenu.jsp" %>
                     
                     
              <Panel id="AcOpdet_PNL_DetailContainer"   styleclass="ACop_PNL_RightPanel" layout="vertical"  sepspacing="0"  >
				
				<!-- Button Pane -->
				
				<Panel id="AcOpdet_PNL_btnPanel"  styleclass="AcOp_PNL_ButtonPanel" >
				 <!-- Panel for tabs -->
					
					
					
					<!-- Tab - 1 (Details) -->			
					<!-- <Image styleclass="Generic_BTN_Image1" imagesrc="tab_selected_btn.png" umeenabled="false" /> -->
					<Button id="OpAc_BTN_accEnq"  name="OpAc_BTN_accEnq" styleclass="Generic_BTN_Button1"  type="button" bgimagesrc="tab_unselected.png" anchor="AndroidTab_BeneficiaryIMPSModify&amp;IMPS_BENF=0&amp;menuId=RMANCP" ><mba:message key="IMPSManageBenf.Details"/></Button>
								
					<!-- Tab - 2 (Add  Beneficiary) -->
					<!-- <Image styleclass="Generic_BTN_Image2" imagesrc="tab_unselected.png" umeenabled="false" /> -->
					<Button id="opAc_BTN_minStmt" name="opAc_BTN_minStmt" styleclass="Generic_BTN_Button2"  type="button" bgimagesrc="tab_selected_btn.png" anchor="AndroidTab_BeneficiaryIMPSAdd&amp;menuId=RMANCP"><mba:message key="IMPSManageBenf.Add_Beneficiary"/></Button>
										
													
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Generic_IMG_Below"/>			
				</Panel>  
				
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
				
					<Panel styleclass="HelpImg_PNL_generic" >
				<mba:Help/>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.Nick_Name"/></Label>
						<Input id="NICK_NAME" name="NICK_NAME" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" layout="horizontal" >
						 
			         <Input id="BENid_INP_IMPSCont1" name="BENid_INP_IMPSCont1" type="checkbox" styleclass="Chkbox_IMG"  />
						<Label id="MMID_MOBILENO" name="MMID_MOBILENO" styleclass="BEN_LBL_checkboxleft"  ><mba:message key="IMPSManageBenf.ADD_MMID_MOBILE"/></Label>
						
					</Panel>	
					
						
					<Panel styleclass="TwoColumn_LBL_generic"   >
						<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.MMID"/></Label>
						<Input id="MMID" name="MMID" type="number"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
						<Panel styleclass="TwoColumn_LBL_generic"  >
							<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.Mobile_Number"/></Label>
							<Input id="MOBILE_NO" name="MOBILE_NO" type="number"  placeholder="" styleclass="BL_INP_inputTop" />
						</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" layout="horizontal" >
						<Input id="BENid_INP_IMPSCont1"   type="checkbox" styleclass="Chkbox_IMG" />
						<Label id="ACCNO_IFSC" name="ACCNO_IFSC" styleclass="BEN_LBL_checkboxleft"  ><mba:message key="IMPSManageBenf.ADD_IFSC_ACCNO"/></Label>
						
					</Panel>	
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.Account_Number"/></Label>
						<Input id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
				
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.IFSC"/></Label>
						<Input id="IFSC_CODE" name="IFSC_CODE" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image  imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 	
					
					
					

					
					
						
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="ButtonConfirm" name="ButtonConfirm" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_BeneficiaryIMPSAdd&amp;menuId=RMANCP"  styleclass="Button_rightGrey_TransferMain">
							<mba:message key="IMPSManageBenf.Reset"/>
						</Button>
						
						<Button id="BtnAddIMPSBenf" name="BtnAddIMPSBenf" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="IMPSManageBenf.Continue"/>
						</Button>
					
					</Panel>
						</Panel>	
					</Panel>
					</Panel>
					
				</Panel>
				<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
				<mba:mbparam/>

</Viewcontainer>


	
	

