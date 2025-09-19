<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryIMPSContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcOpdet_PNL_Workflow" >
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>
					
					
					
					<Panel id="BEN_PNL_NICK_NAME" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BEN_LBL_ NICK_NAME" styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.Nick_Name"/></Label>
						<Input id="NICK_NAME" name="NICK_NAME" type="text"  value="${NICK_NAME}" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel styleclass="TwoColumn_LBL_generic" layout="horizontal" >
						<Input id="BENid_INP_IMPSCont1"   type="checkbox" styleclass="Chkbox_IMG" />
						<Label id="MMID_MOBILENO" name="MMID_MOBILENO" styleclass="BEN_LBL_checkboxleft"  ><mba:message key="IMPSManageBenf.ADD_MMID_MOBILE"/></Label>
						
					</Panel>
						
						
					
						
					<Panel id="BEN_PNL_ADD_MMID" styleclass="TwoColumn_LBL_generic"   >
						<Label id="BEN_LBL_MMID" styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.MMID"/></Label>
						<Input id="MMID" name="MMID" type="number"  value="${MMID}" styleclass="BL_INP_inputTop" />
					</Panel>
					
						<Panel id="BEN_PNL_MobileNo" styleclass="TwoColumn_LBL_generic"  >
							<Label id="BEN_LBL_MobileNo" styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.Mobile_Number"/></Label>
							<Input id="MOBILE_NO" name="MOBILE_NO" type="number"  value="${MOBILE_NO}" styleclass="BL_INP_inputTop" />
						</Panel>
						
						<Panel styleclass="TwoColumn_LBL_generic" layout="horizontal" >
						<Input id="BENid_INP_IMPSCont1"   type="checkbox" styleclass="Chkbox_IMG" />
						<Label id="ACCNO_IFSC" name="ACCNO_IFSC" styleclass="BEN_LBL_checkboxleft"  ><mba:message key="IMPSManageBenf.ADD_IFSC_ACCNO"/></Label>
						
					</Panel>
					
						
					
					<Panel id="BEN_PNL_ACCNO" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_ACCNO" styleclass="ACop_LBL_accDetleft"><mba:message key="IMPSManageBenf.Account_Number"/></Label>
						<Input id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" type="text"  value="${CREDIT_ACCOUNT}" styleclass="BL_INP_inputTop" />
					</Panel>
				
					<Panel id="BEN_PNL_IFSC" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_IFSC" styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.IFSC"/></Label>
						<Input id="IFSC_CODE" name="IFSC_CODE" type="text"  value="${IFSC_CODE}" styleclass="BL_INP_inputTop" />
					</Panel>
					
					
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image id="IMG_PageSeperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 	
					
					
						
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="BtnEditIMPSBenf" name="BtnEditIMPSBenf" type="button"  bgimagesrc="secondary_action_grey.png" value="Login"  styleclass="Button_rightGrey_TransferMain" anchor="AndroidTab_BeneficiaryIMPSModifyReset">
						        <mba:message key="IMPSManageBenf.Reset"/>
						</Button>
						
						<Button id="BtnEditIMPSBenfContinue" name="BtnEditIMPSBenfContinue" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="IMPSManageBenf.Continue"/>
						</Button>
					
					</Panel>
						
					<Input type="text" id="BENF_ID" name="BENF_ID" value="<mba:out name="BENF_ID" object="cache"/>" hidden="1" />
					<Input type="text" id="DB_TS" name="DB_TS" value="<mba:out name="DB_TS" object="cache"/>" hidden="1" />
					
				</Panel>
				<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
				<mba:mbparam/>

</Viewcontainer>


	
	

