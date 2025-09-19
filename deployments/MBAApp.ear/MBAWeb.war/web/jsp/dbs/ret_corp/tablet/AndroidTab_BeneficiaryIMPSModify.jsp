<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryIMPSModify" layout="vertical"  bgimagesrc="fb_login_bg.png" >

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              <%@ include file="AndroidTab_Header.jsp" %>

	
		<!-- Main Lower Panel -->
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
			
				<!-- Quick Links -->
			      <%@ include file="AndroidTab_QuickLinks.jsp" %>

				
			<!--  Submenus -->
			
			 <%@ include file="AndroidTab_BeneficiarySubMenu.jsp" %>
	
			
			<!-- Right Panel Top -->
			 <Panel id="AcOpdet_PNL_DetailContainer"   styleclass="ACop_PNL_RightPanel" layout="vertical"  sepspacing="0"  >
				
				<!-- Button Pane -->
				
				<Panel id="AcOpdet_PNL_btnPanel"  styleclass="AcOp_PNL_ButtonPanel" >
				 <!-- Panel for tabs -->
					
					
					<!-- Tab - 1 (Details) -->			
					<Image styleclass="Generic_BTN_Image1" imagesrc="tab_selected_btn.png" umeenabled="false" />
					<Button id="BtnViewIMPSBenf" name="BtnViewIMPSBenf" styleclass="Generic_BTN_Button1"  type="button" anchor="AndroidTab_BeneficiaryIMPSModify&amp;IMPS_BENF=0&amp;menuId=RMANCP" ><mba:message key="IMPSManageBenf.Details"/></Button>
								
					<!-- Tab - 2 (Add  IMPS) -->
					<Image styleclass="Generic_BTN_Image2" imagesrc="tab_unselected.png" umeenabled="false" />
					<Button id="AddIMPS" name="AddIMPS" styleclass="Generic_BTN_Button2"  type="button" anchor="AndroidTab_BeneficiaryIMPSAdd&amp;menuId=RMANCP"><mba:message key="IMPSManageBenf.Add_Beneficiary"/></Button>
										
													
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Generic_IMG_Below"/>			
				</Panel>
				
				
				
				 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
				
					<Panel styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					
					</Panel>
					
					 <mba:choose>
								<mba:when test="${empty(ValueObject3)}">
					
					            <Panel styleclass="Transfers_Panel_Components" layout="horizontal" >
								  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="IMPSTransfer.No_IMPS_beneficiaries_Found"/></Label>
								</Panel>
					
					</mba:when>
					<mba:otherwise>
					
					<mba:set var="selectedBenfIndex" value="${IMPS_BENF}"></mba:set>
					<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
					<mba:out value="${impsBeneficiary.benNickName}"/>
					<mba:out value="${selectedBenfIndex}"/>
					<mba:set var="currentIndex" value="${position.index}"></mba:set>
					<mba:choose>
					<mba:when test="${selectedBenfIndex eq currentIndex}">
					
					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.Nick_Name"/></Label>
						<Label id="NICK_NAME" name="NICK_NAME" styleclass="ACop_LBL_accDetright"  ><mba:out value="${impsBeneficiary.benNickName}"/></Label>
					</Panel>
					
					
					<mba:choose>
					<mba:when test="${not empty(impsBeneficiary.bnfMmid)}">
					
					<Panel styleclass="TwoColumn_LBL_generic" layout="horizontal" >
						
						<Label id="MMID_MOBILENO" name="MMID_MOBILENO" styleclass="Ben_SubLabel"  ><mba:message key="IMPSManageBenf.MMID_MOBILENO"/></Label>
						
					</Panel>
					
				
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.MMID"/></Label>
						<Label id="MMID" name="MMID" styleclass="ACop_LBL_accDetright" type="number"  ><mba:out value="${impsBeneficiary.bnfMmid}"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.Mobile_Number"/></Label>
						<Label id="MOBILE_NO" name="MOBILE_NO" styleclass="ACop_LBL_accDetright"  type="number"><mba:out value="${impsBeneficiary.bnfMobileNo}"/></Label>
					</Panel>
					
					</mba:when>
					</mba:choose>
					
					
					<mba:choose>
					<mba:when test="${not empty(impsBeneficiary.bnfAcid)}">
					
					<Panel styleclass="TwoColumn_LBL_generic" layout="horizontal" >
						
						<Label id="ACCNO_IFSC" name="ACCNO_IFSC" styleclass="Ben_SubLabel"  ><mba:message key="IMPSManageBenf.IFSC_ACCNO"/></Label>
						
					</Panel>
					
					
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.Account_Number"/></Label>
						<Label id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" styleclass="ACop_LBL_accDetright"   ><mba:out value="${impsBeneficiary.bnfAcid}" entity="ACCOUNTID"/></Label>
					</Panel>
				
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.IFSC"/></Label>
						<Label id="IFSC_CODE" name="IFSC_CODE" styleclass="ACop_LBL_accDetright"   ><mba:out value="${impsBeneficiary.ifscCode}"/></Label>
					</Panel>
					
						
					
					</mba:when>
					</mba:choose>
					<Input type="text" id="NICK_NAME" name="NICK_NAME" value="<mba:out value="${impsBeneficiary.benNickName}"/>" hidden="1" />
						<Input type="number" id="MMID" name="MMID" value="<mba:out value="${impsBeneficiary.bnfMmid}"/>" hidden="1" />
						<Input type="text" id="BENF_ID" name="BENF_ID" value="<mba:out value="${impsBeneficiary.bnfid}"/>" hidden="1" />
						<Input type="text" id="DB_TS" name="DB_TS" value="<mba:out value="${impsBeneficiary.dbTs}"/>" hidden="1" />
						<Input type="number" id="MOBILE_NO" name="MOBILE_NO" value="<mba:out value="${impsBeneficiary.bnfMobileNo}"/>" hidden="1" />
						<Input type="text" id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" value="<mba:out value="${impsBeneficiary.bnfAcid}"/>" hidden="1" />
						<Input type="text" id="IFSC_CODE" name="IFSC_CODE" value="<mba:out value="${impsBeneficiary.ifscCode}"/>" hidden="1" />
					</mba:when>
					</mba:choose>
					</mba:forEach>
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 
					
	
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="BtnEditIMPSBenf" name="BtnEditIMPSBenf" type="submit" bgimagesrc="secondary_action_grey.png"  value="Login"  styleclass="Button_rightGrey_TransferMain">
						<mba:message key="IMPSManageBenf.Modify"/>
						</Button>
						
						<Button id="BtnDeleteIMPSBenf" name="BtnDeleteIMPSBenf" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
						<mba:message key="IMPSManageBenf.Delete"/>
						</Button>
					
					</Panel>	
					</mba:otherwise>
					</mba:choose>
					
				</Panel>
			</Panel> 
		
		</Panel>
		
	
		
		
	</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>

