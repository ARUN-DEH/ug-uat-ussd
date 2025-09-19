<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DematISINEnq" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	<!-- <Panel id="AcOpminStmt_PNL_rtBtm" width="70%" height="82.8%" left="31%" right="0" top="17.2%" bgcolor="#e8eef7" > -->
	<Panel id="AcOpdet_PNL_Workflow"   styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpminStmt_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		</Panel>
		
		<Panel id="AcOpminStmt_PNL_Company" styleclass="Acdem_PNL_DeamtTxn"  layout="horizontal"  >
		
			<Label id="AcOpminStmt_LBL_Company" styleclass="AcDem_LBL_HoldISINleft"  ><mba:message key="DematIsinEnq.cmpnameLabel"/></Label>
			<Input id="Company" name="Company" type="text" styleclass="AcDem_INP_DHoldComp"   />
			
		</Panel>
		
		<Panel id="AcOpminStmt_PNL_DHoldCompany" styleclass="AcOpMinistmy_PNL_textGen"  layout="horizontal"  >
		
			<Label id="AcOpminStmt_LBL_DHoldCompany" styleclass="AcDem_LBL_HoldISINleft"  ><mba:message key="DematIsinEnq.ScripnameLabel"/></Label>
			<Input id="Scrip" name="Scrip" type="text" styleclass="AcDem_INP_DHoldComp"   />
			
		</Panel>
		
				
		<Panel id="line" styleclass="Transfers_Panel_Components">
			       <Image id="AcOpminStmt_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

			<Button id="reset" name="reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_DematISINEnqUrlRq" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="DematIsinEnq.Button.reset"/>
			</Button>
			
			<Button id="GetStatus" name="GetStatus" type="submit" value="Login" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_DematISINEnqDetail" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="DematIsinEnq.Button.status"/>
			</Button>
		
		</Panel>
		
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_DematISINEnq" hidden="1" />
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>
	
</Viewcontainer>




