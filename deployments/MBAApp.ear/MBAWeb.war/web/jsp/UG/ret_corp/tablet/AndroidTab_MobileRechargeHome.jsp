<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ page buffer="128kb" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_MobileRechargeHome" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
		<%@ include file="AndroidTab_Header.jsp" %>    

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			<!-- Submenus -->
			<%@ include file="AndroidTab_VASSubMenu.jsp" %>
			 	
			<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

<!-- main Heading -->
				<Panel styleclass="VAS_PNL_bgclor" layout="horizontal" >
			  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="VAS.MobileRecharge.Title"/></Label>
			</Panel>	
		
		<!-- Main body -->
				
	<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>



					<Panel id="mobile_num" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="VAS.MobileRecharge.MobileNumber"/>
						</Label>
						
						<Input id="Mobno" name="Mobno" type="number" styleclass="BP_Text_right_ServiceBig">
					</Input>

					</Panel>

					<Panel id="service_provider" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="VAS.MobileRecharge.ServiceProvider"/>
						</Label>
                        <Select id="ServiceProvider" name="ServiceProvider" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
							<mba:out name="ServiceproviderlistforTablet" object="cache"/>
						</Select>
						
					</Panel>

					<Panel id="recharge_mode" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="VAS.MobileRecharge.RechargeMode"/>
						</Label>
						 <Select id="RechargeMode" name="RechargeMode" viewmode="picker"  styleclass="Transfers_Dropdown_ServiceBig">
							<mba:out name="RechargeModesDropdownTablet" object="cache"/>
						</Select>
						
					</Panel>

                  <Panel id="circle" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="VAS.MobileRecharge.Circle"/>
						</Label>
						 <Select id="Circle" name="Circle" viewmode="picker"  styleclass="Transfers_Dropdown_ServiceBig">
							<mba:out name="CirclesDropDownTablet" object="cache"/>
						</Select>
						
					</Panel>
					
					
					<Panel id="debit_acc" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="VAS.MobileRecharge.DebitAccount"/>
						</Label>
						 <Select id="DebitAcc" name="DebitAcc" viewmode="picker"  styleclass="Transfers_Dropdown_ServiceBig">
							<mba:out name="FromAccountDisplayDropDownTablet" object="cache"/>
						</Select>
						
					</Panel>



                     <Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label id="Payment_LBL_ENTRY_AMT" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="VAS.MobileRecharge.Amount"/>
						</Label>
						
						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" styleclass="BP_Text_right_ServiceBig" />
						
					</Panel>
					

			<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="Payment_IMG_Page_seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
				 


					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button"  value="Login" anchor="AndroidTab_MobileRechargeHome" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							<mba:message key="VAS.MobileRecharge.ResetButton"/>
						</Button>
						
						<Button id="continueRecharge" name="continueRecharge" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
							<mba:message key="VAS.MobileRecharge.ContinueButton"/>
						</Button>
					</Panel>

			</Panel>
		</Panel>
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
</Viewcontainer>