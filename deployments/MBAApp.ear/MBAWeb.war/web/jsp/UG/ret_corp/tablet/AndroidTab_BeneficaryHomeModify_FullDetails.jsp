<%@ include file="CommonInclude.jsp" %>

<mba:cget var="cocdArrayCurrency" name="cocdArrayCurrency" />
<mba:cget var="benefVoList" name="benefVoList"/>
<mba:cget var="benfDetail" name="editBenfVo"/>
						   
<Viewcontainer id="AndroidTab_BeneficaryHomeModify_FullDetails" layout="vertical"  bgimagesrc="fb_login_bg.png" >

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
                           <mba:when test="${BenfAvailable eq dummyVal}">
                           <Label  styleclass="ACop_LBL_submenuAcc1" ><mba:message key="BeneficiaryHomeAdd.NoBeneficiaryFound"/></Label> 
                           
							
							</mba:when>
							<mba:otherwise>
							
						   
						   
                           <mba:forEach items="${benefVoList}" var="benfVo" varStatus="position">  
                           <Panel  id="BEN__PNLid_BANK"   styleclass="ACop_PNL_submenuSP" >
                                  
                                  <Button  id="BEN_BTN_1" name="BEN_BTN_1" type="button" value="details"
                                  anchor="AndroidTab_BeneficaryHomeDetails&amp;position=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN" ></Button>
                                 <!--  <Image  imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  <Label  id="BEN_LBLid_homeModify"  styleclass="ACop_LBL_submenuAcc1" ><mba:out value="${benfVo.beneficiaryName}" /></Label>
                                  <Label  id="BEN_LBLid_homeModify1" styleclass="ACop_LBL_submenuAcc2" ><mba:out value="${benfVo.beneficiaryNickName}" /></Label>
                                  
                                   <Line  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach>                             
	                      </mba:otherwise>
	                       </mba:choose> 
                           
                           		
		
                           <Label styleclass="ACop_LBL_submenuTitle"><mba:message key="Submenu.IMPS"/></Label>
                       		
                           
                     </Panel>
	
			
			<!-- Right Panel Top -->
			 <Panel id="AcOpdet_PNL_DetailContainer"   styleclass="ACop_PNL_RightPanel" layout="vertical"  sepspacing="0"  >
				
				<!-- Button Pane -->
				
				<Panel id="AcOpdet_PNL_btnPanel"  styleclass="AcOp_PNL_ButtonPanel" >
				 <!-- Panel for tabs -->
					
					
					<!-- Tab - 1 (Details) -->			
					<Image  styleclass="Generic_BTN_Image1" imagesrc="tab_selected_btn.png" umeenabled="false" />
					<Button id="BEN_BTN_homeModifybtn1" name="BEN_BTN_homeModifybtn1"  styleclass="Generic_BTN_Button1"  type="button" anchor="AndroidTab_BeneficaryHomeDetails&amp;position=<mba:out value="0"/>" ><mba:message key="ManageBeneficary.Button.Details"/></Button>
								
					<!-- Tab - 2 (Add Home Bank Beneficiary) -->
					<Image styleclass="Generic_BTN_Image2" imagesrc="tab_unselected.png" umeenabled="false" />
					<Button id="BEN_BTN_homeModifybtn2" name="BEN_BTN_homeModifybtn2" styleclass="Generic_BTN_Button2"  type="button" anchor="AndroidTab_ManageBeneHome"><mba:message key="ManageBeneficary.Button.AddHomeBankBeneficiary"/></Button>
					
					<!-- Tab - 3 (Add Another Bank Beneficiary) -->
					<Image styleclass="Generic_BTN_Image3" imagesrc="tab_unselected.png" umeenabled="false" />
					<Button id="BEN_BTN_homeModifybtn3" name="BEN_BTN_homeModifybtn3" styleclass="Generic_BTN_Button3"  type="button" anchor="AndroidTab_ManageBeneOther"><mba:message key="ManageBeneficary.Button.AddAnotherBankBeneficiary"/></Button>
					
													
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Generic_IMG_Below"/>			
				</Panel>
				
				
				
				 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
				
					<Panel styleclass="HelpImg_PNL_generic" >
				<mba:Help/>
					</Panel>
					
					
						<!-- commented for new Testing -->
					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeModify.BeneficiaryName"/></Label>
						<Label id="BEN_LBL_homeModifylbl1" styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.benfName}" /></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft" ><mba:message key="BeneficiaryHomeModify.NickName"/></Label>
						<Label id="BEN_LBL_homeModifylbl2" styleclass="ACop_LBL_accDetright"  ><mba:out value="${benfDetail.benfNickName}" /></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeModify.EntityType"/></Label>
						<Label id="BEN_LBL_homeModifylbl3" styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.benfEntityType}" /></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeModify.AccountNumber"/></Label>
						<Label id="BEN_LBL_homeModifylbl4" styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.benfAccountNo}" entity="ACCOUNTID"/></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeModify.BankName"/></Label>
						<Label id="BEN_LBL_homeModifylbl5" styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.bnfBankName}" /></Label>
					</Panel>
				
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeModify.BankBranch"/></Label>
						<Label id="BEN_LBL_homeModifylbl6" styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.bnfOtherBankBranch}" /></Label>
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_homeModifylbl7" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeModify.PaymentConfirmationVia"/></Label>
						
					</Panel>
					
					<c:if test="${benfDetail.ntfChannel1 != ''}">
						<Panel styleclass="TwoColumn_LBL_generic" >
							<Label styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel1}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress1}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel2 != ''}">
						<Panel styleclass="TwoColumn_LBL_generic" >
							<Label styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel2}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress2}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel3 != ''}">
						<Panel styleclass="TwoColumn_LBL_generic" >
							<Label styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel3}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress3}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel4 != ''}">
						<Panel styleclass="TwoColumn_LBL_generic" >
							<Label styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel4}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress4}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel5 != ''}">
						<Panel styleclass="TwoColumn_LBL_generic" >
							<Label styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel5}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress5}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel6 != ''}">
						<Panel styleclass="TwoColumn_LBL_generic" >
							<Label styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel6}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress6}</Label>
						</Panel>
					</c:if>
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 
 	
						
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="EditBenfRq" name="EditBenfRq" type="button" anchor="AndroidTab_HomeDetailsModify" bgimagesrc="secondary_action_grey.png" value="Login"  styleclass="Button_rightGrey_TransferMain">
							<mba:message key="BeneficiaryHomeModify.Button.Modify"/>
						</Button>
						
						<Button id="DelBenfRq" name="DelBenfRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="BeneficiaryHomeModify.Button.Delete"/>
						</Button>
					
					</Panel>	
					
				</Panel>
			</Panel> 
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		</Panel>
		
	</Panel>
	
	

</Viewcontainer>


