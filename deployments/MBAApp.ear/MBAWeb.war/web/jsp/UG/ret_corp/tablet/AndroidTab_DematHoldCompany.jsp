<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DematHoldCompany" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<Panel id="AcOpdet_PNL_Workflow"   styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		</Panel>
		
		
		<Panel id="AcOpdet_PNL_Company" styleclass="AcDem_PNL_Holdcompany" layout="horizontal"  sepspacing="0" >
		
			<Label id="AcOpdet_LBL_CompanyName" styleclass="AcDem_LBL_HoldISINleft"  ><mba:message key="DematHoldCmp.CmpNameLabel"/></Label>
			<Input id="Company" name="Company" type="text" size="25" styleclass="AcDem_INP_DHoldComp"   />
			
		</Panel>
		
		
		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="AcOpdet_IMG_Page_Seperator"  imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

			<Button id="reset" name="reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_DematHoldCompany" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="DematHoldCmp.Button.Reset"/>
			</Button>
			
			<Button id="getISIN" name="getISIN" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="DematHoldCmp.Button.GetIsin"/>
			</Button>
		
		</Panel>
		
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>
	
	
				
</Viewcontainer>



