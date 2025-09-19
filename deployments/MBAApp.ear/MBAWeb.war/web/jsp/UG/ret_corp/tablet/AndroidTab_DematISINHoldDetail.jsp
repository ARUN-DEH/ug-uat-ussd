<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DematISINHoldDetail" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	
	<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		
		</Panel>
		
		
		
			<Panel id="AcOpdet_PNL_ISIN_Details" styleclass="AcOpMinistmy_PNL_textGenLeft"  >			
				<Label id="AcOpdet_LBL_ISIN" styleclass="ACop_LBL_accTransLeftBold"    ><mba:message key="DematIsinHoldDet.IsinDetLabel"/></Label>
				
			</Panel>
			
		
					<Panel id="AcOpdet_PNL_ISIN" styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_ISINlbl" styleclass="ACop_LBL_accDetleft"   ><mba:message key="DematIsinHoldDet.isinLabel"/></Label>
						<Label id="AcOpdet_LBL_ISIN_Val" styleclass="ACop_LBL_accDetright"   ><mba:out value="${DEMATISIN_INQUIRY.isinNo}"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_Company" styleclass="TwoColumn_LBL_generic"  >
						<Label id="AcOpdet_LBL_CompanyLbl"  styleclass="ACop_LBL_accDetleft"   ><mba:message key="DematIsinHoldDet.cmpnameLabel"/></Label>
						<Label id="AcOpdet_LBL_CompanyVal" styleclass="ACop_LBL_accDetright"  ><mba:out value="${DEMATISIN_INQUIRY.compName}"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_scripName" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_scripNameLbl" styleclass="ACop_LBL_accDetleft"   ><mba:message key="DematIsinHoldDet.scripnameLabel"/></Label>
						<Label id="AcOpdet_LBL_scripNameVal" styleclass="ACop_LBL_accDetright"   ><mba:out value="${DEMATISIN_INQUIRY.scripName}"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_FaceVal" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_FaceValLbl" styleclass="ACop_LBL_accDetleft"   ><mba:message key="DematIsinHoldDet.fvLabel"/></Label>
						<Label id="AcOpdet_LBL_FaceVal" styleclass="ACop_LBL_accDetright"   ><mba:out value="${DEMATISIN_INQUIRY.faceVal}"/></Label>
					</Panel>
					
					<Panel id="AcOpdet_PNL_Demat_Status" styleclass="TwoColumn_LBL_generic" >
						<Label id="AcOpdet_LBL_Demat_Status_Lbl" styleclass="ACop_LBL_accDetleft"   ><mba:message key="DematIsinHoldDet.DemstatusLabel"/></Label>
						<Label id="AcOpdet_LBL_Demat_Status" styleclass="ACop_LBL_accDetright"   ><mba:out value="${DEMATISIN_INQUIRY.dematStatus}"/></Label>
					</Panel>
															
				
		<Panel id="line" styleclass="Transfers_Panel_Components">
			       <Image id="AcOpdet_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		<Panel id="AcOpdet_PNL_Button" styleclass="AcDem_PNL_OKBtn"  >
			<Button id="AcDemdet_BTN_ViewHold" name="AcDemdet_BTN_ViewHold" type="button" value="Login" styleclass="AcopTrans_BTN_OKMiddle"
				anchor="AndroidTab_DematViewHold" bgimagesrc="secondary_action_grey.png"   >
							<mba:message key="DematIsinHoldDet.Button.ok"/>
			</Button>			
		</Panel>
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		
	</Panel>
	
	

</Viewcontainer>
