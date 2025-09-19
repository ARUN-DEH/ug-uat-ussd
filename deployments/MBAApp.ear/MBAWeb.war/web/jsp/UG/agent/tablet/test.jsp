<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_HomePage" layout="vertical" styleSheet="AB_android_tablet_styles">
	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<Panel height="100%" layout="vertical" left="0" sepSpacing="0" top="0%" width="100%">
			<Image id="Headerimage1" imageSrc="background_db.png" styleClass="FinacleLogoStyle_background" umeenable="false" />
 		</Panel>
 		
		<Panel id="HeaderPanel" layout="Horizontal" styleClass="HeaderPanelStyle">
		     <Image id="Headerimage1" imageSrc="naappicon.png" styleClass="FinacleLogoStyle" umeenable="false" valign="middle" />
             <Label id="HeaderLabel112" styleClass="FinacleHeader" valign="middle">
        	     <fmt:message key="Bank.Name"/>
             </Label>
             <Image id="Headerimage1" imageSrc="pipe.png" styleClass="FinacleLogoStyle_pipe" umeenable="false" />
             <Label id="HeaderLabel112" styleClass="AgencyBankingHeader">
				 <fmt:message key="Product.Name"/>
             </Label>
             <Image id="Headerimage1" imageSrc="logout_button.png" styleClass="FinacleLogoStyle_logout" umeenable="false" valign="middle" />
             <Button anchor="AB_LogOut" id="ML_LOGIN_Button" styleClass="LogoutButtonStyle" type="button" valign="middle" value="Login"> 
	         </Button>
             <Label id="HeaderLabel112" styleClass="logout_label" valign="middle">
			     <fmt:message key="Logout"/>
             </Label>
             <Image id="Headerimage1" imageSrc="logout_button.png" styleClass="FinacleLogoStyle_logout" umeenable="false" valign="middle" />
		</Panel>
		
		<Panel id="HeaderPanel" layout="Horizontal" sepSpacing="15" styleClass="SubHeaderPanelStyle">
		     <Label id="HeaderLabel112" styleClass="SubHeaderLabel" valign="middle">
				<fmt:message key="Welcome"/>   <mba:out value="${USER_NAME}"/>
             </Label>
             <Label id="HeaderLabel112" styleClass="SubHeaderLabel_1">
				<fmt:message key="Last.Logged.On"/>   <mba:out value="${LAST_LOGIN_TIME}"/>
             </Label>
 			 <Button anchor="AB_dashb" id="ML_LOGIN_Button" styleClass="CloseShiftButtonStyle" type="button" valign="middle" value="Home">
		     </Button> 
             <Label id="HeaderLabel112" styleClass="close_shift_label" valign="middle">
			  	<fmt:message key="Close.Shift"/>
             </Label>
             <Image id="Headerimage1" imageSrc="close_shift.png" styleClass="FinacleLogoStyle_close_shift" umeenable="false" valign="middle" />
		</Panel>
           
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle111">
			<Label fontColor="#FFFFFF" fontSize="17" halign="center" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Available.Balance"/>   <mba:out value="${AVAILABLE_BALANCE}"/>
		    </Label>
		     <mba:menuAccess menuid="SHFT">
             <mba:set var="check"> <mba:out value="${SHIFTSTATUS}"/></mba:set>
             <mba:set var="check1">Open</mba:set>
             <mba:set var="check2">Close</mba:set>
             <mba:if test= '${check eq check2 }' >
 			 <Button anchor="AB_OpenShiftRq" type="button" id="ML_LOGIN_Button" styleClass="CloseShiftButtonStyle"  valign="middle" value="AB_OpenShiftRq">
		     </Button> 
             <Label id="HeaderLabel112" styleClass="close_shift_label" valign="middle">
			   <fmt:message key="Shift"/>
             </Label>
             <Image id="Headerimage1" imageSrc="close_shift.png" styleClass="FinacleLogoStyle_close_shift" umeenable="false" valign="middle" />
		    </mba:if>
		    <mba:if test= '${check eq check1 }' >
 			 <Button anchor="AB_CloseShiftRq" type="button" id="ML_LOGIN_Button" styleClass="CloseShiftButtonStyle"  valign="middle" value="AB_CloseShiftRq">
		     </Button> 
             <Label id="HeaderLabel112" styleClass="close_shift_label" valign="middle">
			   <fmt:message key="Shift"/>
             </Label>
             <Image id="Headerimage1" imageSrc="open_shift.png" styleClass="FinacleLogoStyle_open_shift" umeenable="false" valign="middle" />
		    </mba:if>
		    </mba:menuAccess>
		</Panel>
		
		<Panel id="LoginPanel" layout="vertical" styleClass="PanelStyle">
			<mba:menuAccess menuid="A-BE,A-MS,A-30DS,A-BESM">
                <Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_1">
                         <Button anchor="AB_AccountsRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle1_account" type="button" value="account">
                         </Button>
                         <Label id="HeaderLabel112" styleClass="PanelLabel">
                               <fmt:message key="HomePage.Accounts"/> 
                         </Label>
                         <Label id="HeaderLabel112" styleClass="PanelLabel_1">
                               <fmt:message key="HomePage.Accounts.Sub"/>
                         </Label>
                         <Image id="Headerimage1" imageSrc="account.png" styleClass="Panel_logo" umeenable="false" />
                </Panel>
               </mba:menuAccess>
			<mba:menuAccess menuid="CUSTREG">
				<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_2">
					<Button anchor="AB_CustomerRegistrationRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle2" type="button" value="account">
		           	</Button>		         
					<Label id="HeaderLabel112" styleClass="PanelLabel">
						<fmt:message key="HomePage.Customer.Registration"/>
		            </Label>
		            <Label id="HeaderLabel112" styleClass="PanelLabel_1">
						<fmt:message key="HomePage.Customer.Registration.Sub"/> 
			        </Label>
			        <Image id="Headerimage1" imageSrc="customer_regis.png" styleClass="Panel_logo" umeenable="false" />
				</Panel>
			</mba:menuAccess>
			<mba:menuAccess menuid="CD">
			<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_3">
			  	 <Button anchor="AB_CashDeposit" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle3" type="button" value="account">
           		 </Button>
				<Label id="HeaderLabel112" styleClass="PanelLabel">
					<fmt:message key="HomePage.Cash.Deposit"/> 
	            </Label>
	            <Label id="HeaderLabel112" styleClass="PanelLabel_1">
					<fmt:message key="HomePage.Cash.Deposit.Sub"/> 
		        </Label>
		        <Image id="Headerimage1" imageSrc="cash_deposit.png" styleClass="Panel_logo" umeenable="false" />
        	</Panel>
        	</mba:menuAccess>
        	
			<mba:menuAccess menuid="CW">
			<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_4">
				<Button anchor="AB_CashWithdrawal" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle4" type="button" value="account">
	         	</Button>
				<Label id="HeaderLabel112" styleClass="PanelLabel">
					<fmt:message key="HomePage.Cash.Withdrawal"/>
                </Label>
               <Label id="HeaderLabel112" styleClass="PanelLabel_1">
					<fmt:message key="HomePage.Cash.Withdrawal.Sub"/>
		       </Label>
		       <Image id="Headerimage1" imageSrc="cash_with.png" styleClass="Panel_logo" umeenable="false" />
			</Panel>
              </mba:menuAccess>

			<mba:menuAccess menuid="VP-CVAS,VP-AVAS,VR-VC,VR-VA,VR-VM,VR-VMNO,VR-VMNOV,VRVVAS,VR-VWALLET">
			<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_5">
				<Button anchor="AB_VouchersRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle5" type="button" value="account">
	      		</Button>
			   <Label id="HeaderLabel112" styleClass="PanelLabel">
					<fmt:message key="HomePage.Vouchers"/>
                </Label>
               <Label id="HeaderLabel112" styleClass="PanelLabel_1">
					<fmt:message key="HomePage.Vouchers.Sub"/>
		       </Label>
		       <Image id="Headerimage1" imageSrc="blue_cash.png" styleClass="Panel_logo" umeenable="false" />
			</Panel>
			</mba:menuAccess>

			
			<mba:menuAccess menuid="FT-S,FT-IA,FT-IB">
				<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_6">
					<Button anchor="AB_TransfersRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle6" type="button" value="account">
		           	</Button>
					<Label id="HeaderLabel112" styleClass="PanelLabel">
						<fmt:message key="HomePage.Transfers"/>
	                </Label>
	                <Label id="HeaderLabel112" styleClass="PanelLabel_1">
						<fmt:message key="HomePage.Transfers.Sub"/>
			        </Label>
				    <Image id="Headerimage1" imageSrc="transfer.png" styleClass="Panel_logo" umeenable="false" />
				</Panel>
			</mba:menuAccess>
			
			<mba:menuAccess menuid="UM-REG,UM-EDIT,UM-SUSP,UM-UNLOCK,UM-UNSUSP,UM-DEREG,UM-RESPIN">
				<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_7">
					<Button anchor="AB_UserMgmtRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle7" type="button" value="account">
	           		</Button>
					<Label id="HeaderLabel112" styleClass="PanelLabel">
						<fmt:message key="HomePage.Mobile.Money"/>
                	</Label>
               		<Label id="HeaderLabel112" styleClass="PanelLabel_1">
						<fmt:message key="HomePage.Mobile.Money.Sub"/>
		            </Label>
		            <Image id="Headerimage1" imageSrc="mobile_money.png" styleClass="Panel_logo" umeenable="false" />
				</Panel>
			</mba:menuAccess>
			<mba:menuAccess menuid="FT-BPA,FT-BPC">
				<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_8">
			    	 <Button anchor="AB_PayBillerRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle8" type="button" value="account">
		           	 </Button>
					<Label id="HeaderLabel112" styleClass="PanelLabel">
						<fmt:message key="HomePage.Pay.Biller"/>
	                </Label>
	                <Label id="HeaderLabel112" styleClass="PanelLabel_1">
						<fmt:message key="HomePage.Pay.Biller.Sub"/>
		            </Label>
		            <Image id="Headerimage1" imageSrc="payment.png" styleClass="Panel_logo" umeenable="false" />
	        	</Panel>
			</mba:menuAccess>
			<mba:menuAccess menuid="MP-CPIN,MP-EMPR">
			<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_9">
			  	<Button anchor="AB_MyProfileRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle9" type="button" value="account">
	      		</Button>
				<Label id="HeaderLabel112" styleClass="PanelLabel">
					Air Time Top-up
                </Label>
                <Label id="HeaderLabel112" styleClass="PanelLabel_1">
				    Direct or voucher top-up of air time
		        </Label>
		        <Image id="Headerimage1" imageSrc="mobile_recharge.png" styleClass="Panel_logo" umeenable="false" />
			</Panel>
			</mba:menuAccess>
			
			<mba:menuAccess menuid="VP-AVAS,VP-CVAS">
				<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_10">
					<Button anchor="AB_PrepaidServicesRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle10" type="button" value="account">
	           		</Button>
					<Label id="HeaderLabel112" styleClass="PanelLabel">
						<fmt:message key="HomePage.Prepaid.Services"/>
                	</Label>
               		<Label id="HeaderLabel112" styleClass="PanelLabel_1">
						<fmt:message key="HomePage.Prepaid.Services.Sub"/>
		            </Label>
		            <Image id="Headerimage1" imageSrc="value.png" styleClass="Panel_logo" umeenable="false" />
				</Panel>
			</mba:menuAccess>
			
			<mba:menuAccess menuid="R-OPENAC">
			<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_11">
				<Button anchor="AB_OpenAccountRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle11" type="button" value="account">
	           	</Button>
				<Label id="HeaderLabel112" styleClass="PanelLabel">
					<fmt:message key="HomePage.Remote.Account.Lead"/>
	             </Label>
	            <Label id="HeaderLabel112" styleClass="PanelLabel_1">
					<fmt:message key="HomePage.Remote.Account.Lead.Sub"/>
		        </Label>
		        <Image id="Headerimage1" imageSrc="remote_account.png" styleClass="Panel_logo" umeenable="false" />
			</Panel>
			</mba:menuAccess>
			
			
				<mba:menuAccess menuid="R-LOAN">
				<Panel bgColor="#E6E6E6" layout="Horizontal" sepSpacing="5" styleClass="PanelStyle_12">
					<Button anchor="AB_LoanLeadRq" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle12" type="button" value="account">
	           	 	</Button>
					<Label id="HeaderLabel112" styleClass="PanelLabel">
							<fmt:message key="HomePage.Initiate.Loan.Lead"/>
	             	</Label>
	            	<Label id="HeaderLabel112" styleClass="PanelLabel_1">
						<fmt:message key="HomePage.Initiate.Loan.Lead.Sub"/>
		            </Label>
		            <Image id="Headerimage1" imageSrc="loan_ini.png" styleClass="Panel_logo" umeenable="false" />
				</Panel>
			</mba:menuAccess>
			
		</Panel>
			<mba:menuAccess menuid="UM-REG,UM-EDIT,UM-SUSP,UM-UNLOCK,UM-UNSUSP,UM-DEREG,UM-RESPIN">
			<Panel id="LPanel"  layout="Horizontal" styleClass="finalTab" bgColor="#FFFFFF" halign="center">
		    <Panel bgColor="#000000" layout="Vertical"  left="0%" styleClass="PanelStyle_T">
					<Button anchor="AB_UserMgmtRq" bgColor="#4B4B4B" id="ML_LOGIN_Button" styleClass="BlockButtonStyleT" type="button" value="account">
	           		 </Button>
		            <Label id="HeaderLabel112" halign="center"  styleClass="PanelLabelT">
							Agent Management
		            </Label>		            
		            <Image id="Headerimage1" imageSrc="sec1_agent_management.png" styleClass="Panel_logoT" umeenable="false" />                
			</Panel>
			</mba:menuAccess>
		<mba:menuAccess menuid="MP-CPIN,MP-EMPR">	
		<Panel bgColor="#2AFF55" layout="Vertical"  left="20%" styleClass="PanelStyle_T">
				  <Button anchor="AB_MyProfileRq" bgColor="#4B4B4B" id="ML_LOGIN_Button" styleClass="BlockButtonStyleT" type="button" value="account">
	           	</Button>		         
					<Label id="HeaderLabel112" halign="center" styleClass="PanelLabelT">
					<fmt:message key="My.Profile"/>
	             </Label>
	            
		              <Image id="Headerimage1" imageSrc="sec2_my_profile.png" styleClass="Panel_logoT" umeenable="false" />
                
			</Panel>
		</mba:menuAccess>	
		<Panel bgColor="#FFD4FF" layout="Vertical"  left="40%" styleClass="PanelStyle_T">
				  	
		     <Button anchor="#" bgColor="#4B4B4B" id="ML_LOGIN_Button" styleClass="BlockButtonStyleT" type="button" value="account">
	           		 </Button>
			<Label id="HeaderLabel112" halign="center"  styleClass="PanelLabelT">
						Reports
	                </Label>
		              <Image id="Headerimage1" imageSrc="sec3_reports.png" styleClass="Panel_logoT" umeenable="false" />
                
			</Panel>
			<mba:menuAccess menuid="CNTCT">
			<Panel bgColor="#E6E6E6" layout="Vertical"  left="60%" styleClass="PanelStyle_T">
				 <Button anchor="AB_ContactUsRq" bgColor="#4B4B4B" id="ML_LOGIN_Button" styleClass="BlockButtonStyleT" type="button" value="account">
	           		 </Button>
				<Label id="HeaderLabel112" halign="center"  styleClass="PanelLabelT">
					<fmt:message key="Contact.Us"/>
                </Label>
		              <Image id="Headerimage1" imageSrc="sec4_contact_us.png" styleClass="Panel_logoT" umeenable="false" />
			</Panel>
            </mba:menuAccess>
			<Panel bgColor="#FFFFFF" layout="Vertical"  left="80%" styleClass="PanelStyle_T">
				  	<Button anchor="AB_HelpPage" bgColor="#4B4B4B" id="ML_LOGIN_Button" styleClass="BlockButtonStyleT" type="button" value="account">
	           		</Button>
				   <Label id="HeaderLabel112" halign="center"  styleClass="PanelLabelT">
					Help
                </Label>
              	<Image id="Headerimage1" imageSrc="sec5_help.png" styleClass="Panel_logoT" umeenable="false" />
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</ViewContainer>
	