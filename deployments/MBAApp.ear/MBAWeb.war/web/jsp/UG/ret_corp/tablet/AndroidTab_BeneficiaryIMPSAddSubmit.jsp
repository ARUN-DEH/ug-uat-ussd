<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryIMPSAddSubmit" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcOpdet_PNL_Workflow" >
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>
					
					<Panel id="BEN_PNL_Nick_Name" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BEN_LBL_Nick_Name" styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.Nick_Name"/></Label>
						<Label id="BENid_LBL_IMPSAddSubmit1" styleclass="ACop_LBL_accDetright"  >${NICK_NAME}</Label>
						
					</Panel>
					
					
					
					<mba:choose>
					<mba:when test="${not empty(MMID)}">
					<Panel styleclass="TwoColumn_LBL_generic" layout="horizontal" >
						
						<Label id="MMID_MOBILENO" name="MMID_MOBILENO" styleclass="Ben_SubLabel"  ><mba:message key="IMPSManageBenf.MMID_MOBILENO"/></Label>
						
					</Panel>
					
						<Panel id="BEN_PNL_MMID" styleclass="TwoColumn_LBL_generic" >
							<Label id="BEN_LBL_MMID" styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.MMID"/></Label>
							<Label id="BENid_LBL_IMPSAddSubmit2" styleclass="ACop_LBL_accDetright"   >${MMID}</Label>
						</Panel>
						
						<Panel id="BEN_PNL_Mobile_Number" styleclass="TwoColumn_LBL_generic" >
							<Label id="BEN_LBL_Mobile_Number" styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.Mobile_Number"/></Label>
							<Label id="BENid_LBL_IMPSAddSubmit3" styleclass="ACop_LBL_accDetright"   >${MOBILE_NO}</Label>
						</Panel>
					
					</mba:when>
					</mba:choose>
					
					
					<mba:choose>
					<mba:when test="${not empty(CREDIT_ACCOUNT)}">
	
						<Panel styleclass="TwoColumn_LBL_generic" layout="horizontal" >
						
						<Label id="ACCNO_IFSC" name="ACCNO_IFSC" styleclass="Ben_SubLabel"  ><mba:message key="IMPSManageBenf.IFSC_ACCNO"/></Label>
						
					</Panel>
						
						<Panel id="BEN_PNL_ACCNO" styleclass="TwoColumn_LBL_generic" >
							<Label id="BEN_LBL_ACCNO" styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.Account_Number"/></Label>
							<Label id="BENid_LBL_IMPSAddSubmit4" styleclass="ACop_LBL_accDetright"   > <mba:out value="${CREDIT_ACCOUNT}" entity="ACCOUNTID" /></Label>
						</Panel>
					
						<Panel id="BEN_PNL_IFSC" styleclass="TwoColumn_LBL_generic" >
							<Label id="BEN_LBL_IFSC" styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.IFSC"/></Label>
							<Label id="BENid_LBL_IMPSAddSubmit5" styleclass="ACop_LBL_accDetright"   >${IFSC_CODE}</Label>
						</Panel>
					
					</mba:when>
					</mba:choose>
					
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel>
					
					<mba:authorization/>
				
						
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="CancelRq" name="CancelRq" type="button" bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="IMPSManageBenf.Modify"/>
							<Events>
					        <Event type="click" action="onbackkeypressed"/>
				             </Events>
						</Button>
						
						<Button id="BtnAddIMPSConfirm" name="BtnAddIMPSConfirm" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="IMPSManageBenf.Submit"/>
						</Button>
					
					</Panel>
						<Input type="text" id="NICK_NAME" name="NICK_NAME" value="<mba:out name="NICK_NAME" object="cache"/>" hidden="1" />
						<Input type="number" id="MMID" name="MMID" value="<mba:out name="MMID" object="cache"/>" hidden="1" />
						<Input type="number" id="MOBILE_NO" name="MOBILE_NO" value="<mba:out name="MOBILE_NO" object="cache"/>" hidden="1" />
						<Input type="text" id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" value="<mba:out name="CREDIT_ACCOUNT" object="cache"/>" hidden="1" />
						<Input type="text" id="IFSC_CODE" name="IFSC_CODE" value="<mba:out name="IFSC_CODE" object="cache"/>" hidden="1" />
				</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>


	
	

