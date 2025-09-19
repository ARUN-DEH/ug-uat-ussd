<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DematHoldISIN" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<Panel id="AcOpdet_PNL_Workflow"   styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		
		</Panel>
		
		<Panel id="AcOpdet_PNL_Lookup" styleclass="AcDem_PNL_Holdcompany" layout="horizontal"  sepspacing="0" >
		
			<Label id="AcOpdet_PNL_ISIN" styleclass="AcDem_LBL_HoldISINlbl"  ><mba:message key="DematHoldIsin.IsinLabel"/></Label>
			<Input id="ISININPUT" name="ISININPUT" value="<mba:out name="ISININPUTLK" object="cache"/>" type="text" styleclass="AcDem_INP_DholdisinInp"  />
			<Button id="AcdemHoldisin_BTN_ISIN" name="AcdemHoldisin_BTN_ISIN" bgimagesrc="primary_action_blue.png" styleclass="AcdemHoldisin_BTNsty_ISIN" type="button" anchor="AndroidTab_DematHoldCompany" ><mba:message key="DematHoldIsin.Button.lookup"/></Button>
		</Panel>
		
		<!--<Panel id="line" styleclass="Transfers_Panel_Components">
             <Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
        </Panel>                                                        
		
				
		<Panel id="line" styleclass="Transfers_Panel_Components">
			       <Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		--><Panel id="AcOpdet_PNL_submit_ISIN" styleclass="AcDem_PNL_OKBtn"  >
			<Button id="submitISIN" name="submitISIN" type="submit" value="Login" styleclass="AcopTrans_BTN_OKMiddle"
				anchor="AndroidTab_DematISINHoldDetail" bgimagesrc="secondary_action_grey.png"   >
							<mba:message key="DematHoldIsin.Button.submit"/>
			</Button>			
		</Panel>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
		
	</Panel>
	
				
</Viewcontainer>


