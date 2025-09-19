<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ page buffer="128kb" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_IMPSPayment" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
		<%@ include file="AndroidTab_Header.jsp" %>    

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			<!-- Submenus -->
			<%@ include file="AndroidTab_ImmPaymentSubmenu.jsp" %>
			 	
			<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

                <%@include file="AndroidTab_PaymentImpsButtonPanel.jsp" %>	

			
				<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="IMPSTransfer.From_Account_Number"/></Label>
						
						<mba:choose>
						<mba:when test="${not empty(cm.cache['accountids'])}"> 
						<Label id="account" styleclass="ACop_LBL_accDetright"   ><mba:out value="${cm.cache['accountids'][0].accountNickName}"/></Label>
						 <Input type="text" id="account" name="account" value="<mba:out value="${cm.cache['accountids'][0].accountNumber}"/>" hidden="1" />
						 
						</mba:when>
						<mba:otherwise>
						<Label id="account" styleclass="ACop_LBL_accDetright"></Label>
						</mba:otherwise>
						</mba:choose>
					</Panel>

					<Panel id="benifiaciry" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSTransfer.Beneficiary_IFSC"/>
						</Label>
						
						<Input id="IFSCCode" name="IFSCCode" type="text" styleclass="BP_Text_right_Transfer">
					</Input>

					</Panel>

					<Panel id="benifiaciry" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSTransfer.Beneficiary_Account_Number"/>
						</Label>

						<Input id="BNF_ACCT_NUMBER" name="BNF_ACCT_NUMBER" type="text" styleclass="BP_Text_right_Transfer"/>
					</Panel>

					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSTransfer.Amount"/>
						</Label>
						
						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" styleclass="BP_Text_right_TransferSmall" />
						<Label styleclass="Payment_right_Lable">
							<mba:message key="IMPSTransfer.INR"/>
						</Label>
					</Panel>


				

					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="IMPSManageBenf.Remarks"/>
						</Label>
						
						<Input id="Remarks" name="Remarks" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>
           
           
           <Panel id="AcOpdet_PNL_TransType" styleclass="Acdem_PNL_DeamtTxn" layout="horizontal" sepspacing="0">
           <Label id="AcOpdet_LBL_TransType" styleclass="Imps_LBL_left" >
							</Label>
						<Input id="ADD_IMPSBENEFICIARY" name="ADD_IMPSBENEFICIARY" type="checkbox" styleclass="Chkbox_IMG"  value="Y" />
			<Label id="AcOpdet_LBL_Debit" styleclass="ACdep_LBL_checkboxleft"  >
				<mba:message key="IMPSTransfer.Add_to_IMPS_Beneficiary_List"/>
			</Label>
			</Panel>

				<!--  	<Panel styleclass="BEN_PNL_bgclor" layout="horizontal" >
						<Input id="BENid_INP_IMPSCont1" styleclass="BEN_INP_bgcolorINP"  type="checkbox"  />
						<Label id="ADD_IMPSBENEFICIARY" name="ADD_IMPSBENEFICIARY" styleclass="BEN_LBL_checkboxleft"  ><mba:message key="IMPSTransfer.Add_to_IMPS_Beneficiary_List"/></Label>
						
					</Panel>	
							-->
						
				 	<Panel styleclass="TwoColumn_LBL_generic"   >
						<Label styleclass="ACop_LBL_accDetleftAdhoc"   ><mba:message key="IMPSManageBenf.Nick_Name"/></Label>
						<Input id="NICK_NAME" name="NICK_NAME" type="text"  placeholder="" styleclass="BP_Text_right_Transfer" />
					</Panel>
					


					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>

					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="submit"  value="Login" anchor="AndroidTab_PaymentIFSC&amp;Index=0&amp;menuId=IMPSFT" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							<mba:message key="IMPSManageBenf.Reset"/>
						</Button>
						
						<Button id="continueIFSC" name="continueIFSC" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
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