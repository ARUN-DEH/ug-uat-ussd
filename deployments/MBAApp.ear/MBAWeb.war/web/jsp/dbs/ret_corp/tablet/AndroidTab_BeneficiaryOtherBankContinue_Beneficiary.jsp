<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryOtherBankContinue_Beneficiary"
	layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="BEN_PNLid_mastercanvasHomeModify" layout="vertical"
		styleclass="Page_PNL_mastercanvas" sepspacing="0">


		<%@ include file="AndroidTab_Header.jsp" %>

		<!-- Main Lower Panel -->
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal"
			sepspacing="0">

			<!-- Quick Links -->

			<%@ include file="AndroidTab_QuickLinks.jsp" %>

			<!-- Submenus -->

			<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png"
				layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0">

				<!-- <Image imagesrc="middlepane_bg.png" umeenabled="false" width="100%" 
					height="100%" /> -->

				<Label styleclass="ACop_LBL_submenuTitle"><mba:message key="Submenu.AddHomeOther"/></Label>
				
				<mba:choose>
					<mba:when test="${not empty(ValueObject2)}">
						<mba:forEach items="${ValueObject2}" var="benfList" varStatus="position">
							<Panel id="BEN__PNLid_BANK" styleclass="ACop_PNL_submenuSP">

								<Button id="BEN_BTN_1" name="BEN_BTN_1" type="button" value="details"
									anchor="AndroidTab_BeneficaryHomeDetails&amp;position=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN"></Button>
								<!-- <Image imagesrc="selected.png" umeenabled="false" width="100%"
									height="100%" left="0%" top="0%" /> -->
								<Label id="BEN_LBLid_homeModify" styleclass="ACop_LBL_submenuAcc1">
									<mba:out value="${benfList.beneficiaryName}" />
								</Label>
								<Label id="BEN_LBLid_homeModify1" styleclass="ACop_LBL_submenuAcc2">
									<mba:out value="${benfList.beneficiaryNickName}" />
								</Label>

								<Line styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />
							</Panel>
						</mba:forEach>
					</mba:when>
				</mba:choose>



				<Label styleclass="ACop_LBL_submenuTitle"><mba:message key="Submenu.IMPS"/></Label>




			</Panel>


			<Panel id="AcOpdet_PNL_DetailContainer" styleclass="ACop_PNL_RightPanel"
				layout="vertical" sepspacing="0">

				<!-- Button Pane -->

				<Panel id="AcOpdet_PNL_btnPanel" styleclass="AcOp_PNL_ButtonPanel">
					<!-- Panel for tabs -->


					<!-- Tab - 1 (Details) -->
					<!-- <Image styleclass="Generic_BTN_Image1" imagesrc="tab_unselected.png" 
						umeenabled="false" /> -->
					<Button id="BEN_BTN_homeModifybtn1" name="BEN_BTN_homeModifybtn1" styleclass="Generic_BTN_Button1"
						bgimagesrc="tab_unselected.png" type="button"
						anchor="AndroidTab_ManageBeneDetails&amp;position=<mba:out value="0"/>"><mba:message key="ManageBeneficary.Button.Details"/></Button>

					<!-- Tab - 2 (Add Home Bank Beneficiary) -->
					<!-- <Image styleclass="Generic_BTN_Image2" imagesrc="tab_unselected.png" 
						umeenabled="false" /> -->
					<Button id="BEN_BTN_homeModifybtn2" name="BEN_BTN_homeModifybtn2" styleclass="Generic_BTN_Button2"
						bgimagesrc="tab_unselected.png" type="button"
						anchor="AndroidTab_ManageBeneHome"><mba:message key="ManageBeneficary.Button.AddHomeBankBeneficiary"/></Button>

					<!-- Tab - 3 (Add Another Bank Beneficiary) -->
					<!-- <Image styleclass="Generic_BTN_Image3" imagesrc="tab_selected_btn.png" 
						umeenabled="false" /> -->
					<Button id="BEN_BTN_homeModifybtn3" name="BEN_BTN_homeModifybtn3" styleclass="Generic_BTN_Button3"
						bgimagesrc="tab_selected_btn.png" type="button"
						anchor="AndroidTab_ManageBeneOther"><mba:message key="ManageBeneficary.Button.AddAnotherBankBeneficiary"/></Button>


					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
						styleclass="Generic_IMG_Below" />
				</Panel>

				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow"
					layout="vertical" sepspacing="0" vscrollable="true">


					<Panel styleclass="HelpImg_PNL_generic">
				<mba:Help/>
					</Panel>

					<Panel styleclass="BEN_PNL_bgclor">
						<Label styleclass="BEN_LBL_bgclorLBL"><mba:message key="BeneficiaryOtherAdd.BeneficiaryDetails"/></Label>

					</Panel>


					<Panel styleclass="TwoColumn_LBL_generic">
						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="BeneficiaryOtherAdd.BeneficiaryName"/></Label>
						<Input id="BNF_NAME" name="BNF_NAME" type="text" placeholder=""
							styleclass="BL_INP_inputTop" />
					</Panel>

					<Panel styleclass="TwoColumn_LBL_generic">
						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="BeneficiaryOtherAdd.NickName"/></Label>
						<Input id="BNF_NICK_NAME" name="BNF_NICK_NAME" type="text" placeholder=""
							styleclass="BL_INP_inputTop" />
					</Panel>

					<Panel styleclass="TwoColumn_LBL_generic">
						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="BeneficiaryOtherAdd.AccountNumber"/></Label>
						<Input id="BNF_ACCT_NUMBER" name="BNF_ACCT_NUMBER" type="text" placeholder=""
							styleclass="BL_INP_inputTop" />
					</Panel>

					<Panel styleclass="TwoColumn_LBL_generic">
					
					<Label styleclass="ACop_LBL_accDetleft"><mba:message key="BeneficiaryOtherAdd.AccountType"/></Label>
						<Select id="BNF_ACCOUNT_TYPE" name="BNF_ACCOUNT_TYPE" styleclass="BLCont_INP_Select" viewmode="picker">
							<mba:forEach items="${ValueObject5}" var="cocd" >																			
										<Option value="<mba:out value="${cocd.code}" />"> 										
											<mba:out value="${cocd.description}" />
										</Option>										
							</mba:forEach>
							
							
						</Select>
					</Panel>

						

					<Panel styleclass="TwoColumn_LBL_generic">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="BeneficiaryOtherAdd.Currency"/></Label>
						<Select id="BNF_ACCT_CRN" name="BNF_ACCT_CRN" styleclass="BLCont_INP_Select" viewmode="picker">
							
							
							<mba:forEach items="${ValueObject6}" var="cocd" >																			
										<Option value="<mba:out value="${cocd.code}" />"> 										
											<mba:out value="${cocd.description}" />
										</Option>										
							</mba:forEach>
							
						</Select>
					</Panel>

					<Panel styleclass="TwoColumn_LBL_generic">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="BeneficiaryOtherAdd.Network"/></Label>
						<Select id="BNF_NETWORK_TYPE" name="BNF_NETWORK_TYPE" styleclass="BLCont_INP_Select"
							viewmode="picker">
							<mba:forEach items="${ValueObject7}" var="cocd">
																										
								<mba:choose>
									<mba:when test="${cocd.code ne 'WIB'}">																		
										<Option value="<mba:out value="${cocd.code}" />"> 										
											<mba:out value="${cocd.description}" />
										</Option>	
									</mba:when>
								</mba:choose>									
							</mba:forEach>
							
							
							
						</Select>
					</Panel>

					
					<mba:if test="${USERTYPE eq '2'}">				
					<Panel styleclass="TwoColumn_LBL_generic" >
					
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAdd.AccessType"/></Label>
						<Select id="BNF_ACCESS_TYPE" name="BNF_ACCESS_TYPE" styleclass="BLCont_INP_Select"   viewmode="picker">
							<mba:forEach items="${ACCESSTYPE}" var="cocd">							
							<Option value="${cocd.code}" ><mba:out value="${cocd.description}" /></Option>
							</mba:forEach>
						</Select>
					</Panel>
					</mba:if>

					

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>



					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal">

						<Button id="ButtonConfirm" name="ButtonConfirm" type="button" bgimagesrc="secondary_action_grey.png"
							value="Login" anchor="AndroidTab_ManageBeneOther"
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="BeneficiaryOtherAdd.Button.Reset"/> 
						</Button>

						<Button id="ContinueOthRq" name="ContinueOthRq" type="submit" value="Login"
							bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="BeneficiaryOtherAdd.Button.Continue"/>
						</Button>

					</Panel>


				</Panel>
			</Panel>
		</Panel>
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />
	</Panel>

	
	
</Viewcontainer>


	
	

