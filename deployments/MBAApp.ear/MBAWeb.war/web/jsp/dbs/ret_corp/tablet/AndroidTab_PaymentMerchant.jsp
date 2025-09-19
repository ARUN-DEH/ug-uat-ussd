<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_PaymentMerchant" layout="vertical" bgimagesrc="fb_login_bg.png" >
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
	
	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
		<%@ include file="AndroidTab_Header.jsp" %>    

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			<!-- Submenus -->
			<%@ include file="AndroidTab_ImmPaymentSubmenu.jsp" %>
			 	
			<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

                <%@include file="AndroidTab_PaymentImpsButtonPanel.jsp" %>


	
				<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true"  sepspacing="0" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">
						<Label id="Payment_LBL_ACCOUNT_NUMBER" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="IMPSTransfer.From_Account_Number"/></Label>
						<mba:set var="selectedIndex" value="${Index}"></mba:set>
        				<mba:forEach items="${cm.cache['accountids']}" var="account" varStatus="position">
						<mba:set var="currentIndex" value="${position.index}"></mba:set>
						<mba:choose>
						<mba:when test="${selectedIndex eq currentIndex}">
						<Label id="DEBIT_ACCOUNT" styleclass="ACop_LBL_accDetright"   ><mba:out value="${account.accountNickName}"/></Label>
						<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="${position.index}" hidden="1" /> 
						<Input type="text" id="account" name="account" value="${account.accountNumber}" hidden="1" />   
						</mba:when>
						</mba:choose>
						</mba:forEach>
					</Panel>

					<Panel id="benifiaciry" styleclass="Transfers_Panel_Components">
						<Label id="Payment_LBL_MMID" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSTransfer.Merchant_MMID"/>
						</Label>
						
						<Input id="MMID" name="MMID" type="number" styleclass="BP_Text_right_Transfer"/>
					</Panel>

					<Panel id="benifiaciry" styleclass="Transfers_Panel_Components">
						<Label id="Payment_LBL_Mobile_Number" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSTransfer.Merchant_Mobile_Number"/>
						</Label>

						<Input id="MobileNumber" name="MobileNumber" type="number" styleclass="BP_Text_right_Transfer"/>
					</Panel>

					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label id="Payment_LBL_ENTRY_AMT" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSTransfer.Amount"/>
						</Label>
						
						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" styleclass="BP_Text_right_TransferSmall" />
						<Label id="Payment_LBL_INR" styleclass="Payment_right_Lable">
							<mba:message key="IMPSTransfer.INR"/>
						</Label>
					</Panel>

					<Panel id="Reference" styleclass="Transfers_Panel_Components">
						<Label id="Payment_LBL_Reference" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSTransfer.Reference"/>
						</Label>
						
						<Input id="REFERENCE" name="REFERENCE" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="Payment_IMG_Page_seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>

					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="ResetMerchantPay" name="ResetMerchantPay" type="submit"  value="Login" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							<mba:message key="IMPSManageBenf.Reset"/>
						</Button>
						<Button id="BtnIMPSMerchantPmt" name="BtnIMPSMerchantPmt" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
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