<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_PaymentIMPSBenificiary" layout="vertical" bgimagesrc="fb_login_bg.png">

	
	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
		<%@ include file="AndroidTab_Header.jsp" %>    

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			<!-- Submenus -->
			<%@ include file="AndroidTab_ImmPaymentSubmenu.jsp" %>

<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
				
				<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

           <Panel styleclass="VAS_PNL_bgclor" layout="horizontal" >
			  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="IMPSTransfer.IMPS_Beneficiary_Title"/></Label>
			</Panel>	


					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					

					<Panel id="from" styleclass="Transfers_Panel_Components">
							<Label id="Payment_PNL_From" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="IMPSTransfer.FROM"/></Label>
							<Select id="account" name="account" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
								<mba:forEach items="${cm.cache['accountids']}" var="account" varStatus="position"> 
									<Option value="<mba:out value="${account.accountNumber}"/>"
										<mba:if test="${position.index==0}">selected="1"</mba:if>>
											<mba:out value="${account.accountNickName}"/>
									</Option>
								</mba:forEach> 
							</Select>
					</Panel>

					
					
					<Panel id="Nick" styleclass="Transfers_Panel_Components">

						<Label id="Payment_LBL_NickName" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="IMPSManageBenf.Nick_Name"/></Label>
	
						<mba:set var="selectedIndex" value="${BenfIndex}"></mba:set>
        				<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
						<mba:set var="currentIndex" value="${position.index}"></mba:set>
						<mba:choose>
						<mba:when test="${selectedIndex eq currentIndex}">
						<Label id="BENF_NICKNAME" styleclass="ACop_LBL_accDetright"><mba:out value="${impsBeneficiary.benNickName}"/></Label>
						<Input type="text" id="BENF_NICKNAME" name="BENF_NICKNAME" value="<mba:out value="${impsBeneficiary.benNickName}"/>" hidden="1" />   
						<Input type="number" id="MMID" name="MMID" value="<mba:out value="${impsBeneficiary.bnfMmid}"/>" hidden="1" />
						<Input type="number" id="MobileNumber" name="MobileNumber" value="<mba:out value="${impsBeneficiary.bnfMobileNo}"/>" hidden="1" />
						<Input type="text" id="BNF_ACCT_NUMBER" name="BNF_ACCT_NUMBER" value="<mba:out value="${impsBeneficiary.ifscCode}"/>" hidden="1" />
						<Input type="text" id="IFSCCode" name="IFSCCode" value="<mba:out value="${impsBeneficiary.bnfAcid}"/>" hidden="1" />
						</mba:when>
						</mba:choose>
						</mba:forEach>
					</Panel>
					
					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label id="Payment_LBL_Amount" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSTransfer.Amount"/>
						</Label>
						
						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" styleclass="BP_Text_right_TransferSmall" />
						<Label styleclass="Payment_right_Lable">
							<mba:message key="IMPSTransfer.INR"/>
						</Label>
					</Panel>
				
					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label id="Payment_LBL_Remarks" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSManageBenf.Remarks"/>
						</Label>
						
						<Input id="Remarks" name="Remarks" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>

					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="ResetBenfTransfer" name="ResetBenfTransfer" type="submit"  value="Login" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							<mba:message key="IMPSManageBenf.Reset"/>
						</Button>
						<Button id="BtnIMPSBenfFT" name="BtnIMPSBenfFT" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
							<mba:message key="IMPSManageBenf.Continue"/>
						</Button>
					</Panel>

	</Panel>
	</Panel>
	</Panel>
	</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>