<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryIMPSDelete" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
				
			<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic">
				<mba:Help/>	
			</Panel>
			
			
			<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="IMPSManageBenf.Remarks"/> </Label>
						<Input id="INPDelImpsBenfConfirm" name="INPDelImpsBenfConfirm" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
			
			
						
		
			
				<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>
				
			
					<mba:authorization/>
		
		
             
             <Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="BtnDelImpsBenfModify" name="BtnDelImpsBenfModify" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_BeneficiaryIMPSModify&amp;IMPS_BENF=${IMPS_BENF}&amp;menuId=RMANCP" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="IMPSManageBenf.Cancel"/>
						</Button>
						
						<Button id="BtnDelImpsBenfConfirm" name="BtnDelImpsBenfConfirm" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="IMPSManageBenf.Submit"/>
						</Button>
					
			</Panel>
				<Input type="text" id="NICK_NAME" name="NICK_NAME" value="<mba:out name="NICK_NAME" object="cache"/>" hidden="1" />
						<Input type="number" id="MMID" name="MMID" value="<mba:out name="MMID" object="cache"/>" hidden="1" />
						<Input type="text" id="BENF_ID" name="BENF_ID" value="<mba:out name="BENF_ID" object="cache"/>" hidden="1" />
						<Input type="text" id="DB_TS" name="DB_TS" value="<mba:out name="DB_TS" object="cache"/>" hidden="1" />
						<Input type="number" id="MOBILE_NO" name="MOBILE_NO" value="<mba:out name="MOBILE_NO" object="cache"/>" hidden="1" />
						<Input type="text" id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" value="<mba:out name="CREDIT_ACCOUNT" object="cache"/>" hidden="1" />
						<Input type="text" id="IFSC_CODE" name="IFSC_CODE" value="<mba:out name="IFSC_CODE" object="cache"/>" hidden="1" />	
	</Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>
