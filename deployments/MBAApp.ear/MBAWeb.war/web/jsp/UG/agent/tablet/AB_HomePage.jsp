<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_HomePage" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >

		<Panel id="HeaderPanel" styleclass="HeaderPanelStyle">
			<Image id="AL_logo_left" imagesrc="finacle_logo.png" valign="middle" umeenabled="false"  />
			
			<Image id="logo_pipe" valign="middle" left="200" imagesrc="pipe.png" styleclass="FinacleLogoStyle_pipe" umeenabled="false" />
			
			<Label id="HeaderLabel112" styleclass="AgencyBankingHeader" valign="middle">
				<fmt:message key="Product.Name"/>
			</Label>						
			
			 <Button anchor="AB_LogOut" id="ML_LOGIN_Button" styleclass="LogoutButtonStyle" bgimagesrc="logout.png" halign="right" valign="middle" type="button" value="Login" marginright="10">
			 </Button>		
		</Panel>

			<Panel bgcolor="#FFFFFF" id="welcomePanel" sepspacing="0" styleclass="SubHeaderPanelStyle">
			<Image imagesrc="user_icon.png"  umeenabled="false" valign="middle" styleclass="userIcon"/>
			     
				<Panel sepspacing="0" layout="vertical" styleclass="userIcon11">
					<Label id="HeaderLabel112" styleclass="SubHeaderLabel" valign="middle"> 
						<fmt:message key="Welcome"/> <mba:out value="${sessionScope.loginVO.firstName}"/> <mba:out value="${sessionScope.loginVO.lastName}"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="SubHeaderLabel_1" valign="middle">
						<fmt:message key="Last.Logged.On"/> <mba:out value="${sessionScope.loginVO.lastLoginDate}"/> 
					</Label>
				</Panel>			 
			
			<Panel sepspacing="0" layout="horizontal" styleclass="BalanceStyle" halign="right" marginright="150">
				
				<%@ include file="AB_AvailableBalance.jsp"%>
        	</Panel>
        	
				<mba:menuAccess menuid="SHFT">
				<mba:set var="check"> <mba:out value="${SHIFTSTATUS}"/></mba:set>
				<mba:set var="check1">Open</mba:set>
				<mba:set var="check2">Close</mba:set>
				<mba:if test= '${check eq check2 }' >
					<Button anchor="AB_OpenShiftRq" type="button" id="ML_LOGIN_Button" imagesrc="shift_open.png" styleclass="openShift" valign="middle" value="AB_OpenShiftRq">
					</Button>		
					<Image id="Headerimage1" imagesrc="close_shift.png" styleclass="FinacleLogoStyle_close_shift" umeenabled="false" valign="middle"/>
				</mba:if>
				<mba:if test= '${check eq check1 }' >			
					<Button anchor="AB_CloseShiftRq" type="button" id="ML_LOGIN_Button" imagesrc="shift_close.png" styleclass="openShift" halign="right" valign="middle" value="AB_CloseShiftRq" marginright="10">
						</Button> 			
				</mba:if>
				</mba:menuAccess>
            </Panel>

            <Panel id="LoginPanel" styleclass="HomePanel12" halign="center">
            	
                  <mba:set var="checkMenu0"><mbaParams:menuIdValue menuid="CUSTREG"/></mba:set>
                  	<mba:set var="checkMenu1"><mbaParams:menuIdValue menuid="BALINQ,MINIST,30DAYST"/></mba:set>
                  <mba:set var="checkMenu2"><mbaParams:menuIdValue menuid="CD"/></mba:set>
                  <mba:set var="checkMenu3"><mbaParams:menuIdValue menuid="CW"/></mba:set>
                  <mba:set var="checkMenu4"><mbaParams:menuIdValue menuid="VI-A3,VI-C3,VR-VC,VR-VA"/></mba:set>
                  <mba:set var="checkMenu5"><mbaParams:menuIdValue menuid="FT-S,FT-IA,FT-IB"/></mba:set>
                  <mba:set var="checkMenu6"><mbaParams:menuIdValue menuid="UM-REG,UM-View,UM-EDIT,UM-SUSP,UM-UNLOCK,UM-UNSUSP,UM-DEREG,UM-RESPIN"/></mba:set>
                  <mba:set var="checkMenu7"><mbaParams:menuIdValue menuid="FT-BPA,FT-BPC"/></mba:set>
                  <mba:set var="checkMenu8"><mbaParams:menuIdValue menuid="PA-AMOB,PA-CMOB,PA-AMOBVOU,PA-CMOBVOU"/></mba:set>
                  <mba:set var="checkMenu9"><mbaParams:menuIdValue menuid="CONTACTUS"/></mba:set>
                  <mba:set var="checkMenu10"><mbaParams:menuIdValue menuid="R-OPENAC"/></mba:set>
                  <mba:set var="checkMenu11"><mbaParams:menuIdValue menuid="R-LOAN"/></mba:set>
                  
	                  <mba:set var="leftPos" value="0"></mba:set>
		              <mba:set var="topPos" value="0"></mba:set>
		              <mba:set var="topCount" value="0"></mba:set>
	                 <mba:set var="dummy" value="0"></mba:set>
		                 
		                 
		           <mba:choose>
	                <mba:when test ='${DEVICE_TYPE eq "iostab"}'  >
                       <mba:set var="dummy" value="250"></mba:set>
                    </mba:when>
                    <mba:otherwise>
                       <mba:set var="dummy" value="306"></mba:set>
                    </mba:otherwise>
			       </mba:choose>
			
              

                <mba:if test='${checkMenu0 eq "1"}'>	 
                  <mba:menuAccess menuid="CUSTREG">
                        <mba:if test='${topCount eq "4"}'>
                        			<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			                   		<mba:set var="leftPos" value="0"></mba:set>
			            </mba:if>
                        
                        <Panel sepspacing="0" styleclass="PanelStyle_2" top="${topPos}" left="${leftPos}" >
                            <Button anchor="AB_CustomerRegistrationRq" id="ML_LOGIN_Button" styleclass="BlockButtonStyle2" type="button" value="account">
                       		</Button>                  
                            <Label id="HeaderLabel112" styleclass="PanelLabel">
                            	<fmt:message key="HomePage.Customer.Registration"/>
                        	</Label>
                        	<Label id="HeaderLabel112" styleclass="PanelLabel_1">
                            	<fmt:message key="HomePage.Customer.Registration.Sub"/> 
                          	</Label>
                          	<Image id="Headerimage1" imagesrc="customer_regis.png" styleclass="Panel_logo" umeenabled="false" />
                        </Panel>
                        
                        <mba:set var="leftPos" value="${leftPos + dummy}"></mba:set>
	                	<mba:set var="topCount" value="${topCount+1}"></mba:set>
                  </mba:menuAccess>
                    
                </mba:if>
                
                
                
                
			   	<mba:if test='${checkMenu1 eq "1"}'>
			    	<mba:menuAccess menuid="BALINQ,MINIST,30DAYST">
			    	<mba:if test='${topCount eq "4"}'>
			    		<mba:set var="topCount" value="0"></mba:set>
			    		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			    		<mba:set var="leftPos" value="0"></mba:set>
			    	</mba:if>
                
                <Panel sepspacing="0" styleclass="PanelStyle_1" top="${topPos}" left="${leftPos}">
                         <Button anchor="AB_AccountsRq" id="ML_LOGIN_Button" styleclass="BlockButtonStyle1_account" type="button" value="account">
                         </Button>
                         <Label id="HeaderLabel112"  styleclass="PanelLabel">
                               <fmt:message key="HomePage.Accounts"/> 
                         </Label>
                         <Label id="HeaderLabel112"  styleclass="PanelLabel_1" >
                               <fmt:message key="HomePage.Accounts.Sub"/>
                         </Label>
                         <Image id="Headerimage1" imagesrc="account.png" styleclass="Panel_logo" umeenabled="false" />              
                </Panel>
                
                <mba:set var="leftPos" value="${leftPos + dummy}"></mba:set>
	            <mba:set var="topCount" value="${topCount+1}"></mba:set>
                </mba:menuAccess>
				</mba:if>
                 
                <mba:if test='${checkMenu2 eq "1"}'>	
                <mba:menuAccess menuid="CD"> 
                <mba:if test='${topCount eq "4"}'>
                   <mba:set var="topCount" value="0"></mba:set>
			       <mba:set var="topPos" value="${topPos+152}"></mba:set>
			       <mba:set var="leftPos" value="0"></mba:set>
			    </mba:if>
                
                <Panel sepspacing="0" styleclass="PanelStyle_3" top="${topPos}" left="${leftPos}"  >
                   	<Button anchor="AB_CashDeposit"   id="ML_LOGIN_Button" styleclass="BlockButtonStyle3" type="button" value="account">
                   	</Button>
                   	<Label id="HeaderLabel112" styleclass="PanelLabel">
                   		<fmt:message key="HomePage.Cash.Deposit"/> 
                  	</Label>
                  	<Label id="HeaderLabel112" styleclass="PanelLabel_1">
                        <fmt:message key="HomePage.Cash.Deposit.Sub"/> 
                    </Label>
                    <Image id="Headerimage1" imagesrc="cash_deposit.png" styleclass="Panel_logo" umeenabled="false" />
            	</Panel>
            	
            	<mba:set var="leftPos" value="${leftPos + dummy}"></mba:set>
	            <mba:set var="topCount" value="${topCount+1}"></mba:set>
           		</mba:menuAccess> 
            	</mba:if>
            
                 
                 <mba:if test='${checkMenu3 eq "1"}'>	
                  <mba:menuAccess menuid="CW">
                  <mba:if test='${topCount eq "4"}'>
			                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="leftPos" value="0"></mba:set>
			      </mba:if>
                  <Panel sepspacing="0"  styleclass="PanelStyle_4" top="${topPos}" left="${leftPos}" >
                        <Button anchor="AB_CashWithdrawal" id="ML_LOGIN_Button" styleclass="BlockButtonStyle4" type="button" value="account">
                  </Button>
                        <Label id="HeaderLabel112" styleclass="PanelLabel">
                              <fmt:message key="HomePage.Cash.Withdrawal"/>
                </Label>
               <Label id="HeaderLabel112" styleclass="PanelLabel_1">
                              <fmt:message key="HomePage.Cash.Withdrawal.Sub"/>
                   </Label>
                   <Image id="Headerimage1" imagesrc="cash_with.png" styleclass="Panel_logo" umeenabled="false" />
                  </Panel>
                  <mba:set var="leftPos" value="${leftPos+dummy}"></mba:set>
	            <mba:set var="topCount" value="${topCount+1}"></mba:set>
                  	</mba:menuAccess>
              	
			</mba:if>
             

                <mba:if test='${checkMenu4 eq "1"}'>	
                  <mba:menuAccess menuid="VI-A3,VI-C3,VR-VC,VR-VA">
                  <mba:if test='${topCount eq "4"}'>
			                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="leftPos" value="0"></mba:set>
			      </mba:if>
                  <Panel sepspacing="0" styleclass="PanelStyle_5" top="${topPos}" left="${leftPos}">
                        <Button anchor="AB_VouchersRq" id="ML_LOGIN_Button" styleclass="BlockButtonStyle5" type="button" value="account">
                        </Button>
                     <Label id="HeaderLabel112" styleclass="PanelLabel">
                              <fmt:message key="HomePage.Vouchers"/>
                </Label>
               <Label id="HeaderLabel112" styleclass="PanelLabel_1">
                              <fmt:message key="HomePage.Vouchers.Sub"/>
                   </Label>
                   <Image id="Headerimage1" imagesrc="blue_cash.png" styleclass="Panel_logo" umeenabled="false" />
                  </Panel>
                   <mba:set var="leftPos" value="${leftPos+dummy}"></mba:set>
	              <mba:set var="topCount" value="${topCount+1}"></mba:set>
               </mba:menuAccess>
                 
			</mba:if>

                  
                      <mba:if test='${checkMenu5 eq "1"}'>	
                  <mba:menuAccess menuid="FT-S,FT-IA,FT-IB">
                  <mba:if test='${topCount eq "4"}'>
                		<mba:set var="topPos" value="${topPos+152}"></mba:set>
                		<mba:set var="topCount" value="0"></mba:set>
                		<mba:set var="leftPos" value="0"></mba:set>
   		 		 </mba:if>
                        <Panel sepspacing="0" styleclass="PanelStyle_6" top="${topPos}" left="${leftPos}" >
                              <Button anchor="AB_TransfersRq" id="ML_LOGIN_Button" styleclass="BlockButtonStyle6" type="button" value="account">
                       </Button>
                              <Label id="HeaderLabel112" styleclass="PanelLabel">
                                    <fmt:message key="HomePage.Transfers"/>
                      </Label>
                      <Label id="HeaderLabel112" styleclass="PanelLabel_1">
                                    <fmt:message key="HomePage.Transfers.Sub"/>
                          </Label>
                            <Image id="Headerimage1" imagesrc="transfer.png" styleclass="Panel_logo" umeenabled="false" />
                        </Panel>
                        <mba:set var="leftPos" value="${leftPos+dummy}"></mba:set>
	             <mba:set var="topCount" value="${topCount+1}"></mba:set>
                 </mba:menuAccess>
           		 
             </mba:if>
                  
              <mba:if test='${checkMenu6 eq "1"}'>	    
                  <mba:menuAccess menuid="">
                  <mba:if test='${topCount eq "4"}'>
			                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="leftPos" value="0"></mba:set>
			      </mba:if> 
                        <Panel sepspacing="0" styleclass="PanelStyle_7" top="${topPos}" left="${leftPos}" >
                              <Button anchor="AB_MobileMoney" id="ML_LOGIN_Button" styleclass="BlockButtonStyle7" type="button" value="account">
                        </Button>
                              <Label id="HeaderLabel112" styleclass="PanelLabel">
                                    <fmt:message key="HomePage.Mobile.Money"/>
                  </Label>
                        <Label id="HeaderLabel112" styleclass="PanelLabel_1">
                                    <fmt:message key="HomePage.Mobile.Money.Sub"/>
                        </Label>
                        <Image id="Headerimage1" imagesrc="mobile_money.png" styleclass="Panel_logo" umeenabled="false" />
                        </Panel>
                        <mba:set var="leftPos" value="${leftPos+dummy}"></mba:set>
	              		<mba:set var="topCount" value="${topCount+1}"></mba:set>
                </mba:menuAccess>
                  
             </mba:if> 
                 
                 <mba:if test='${checkMenu7 eq "1"}'>	
                  <mba:menuAccess menuid="FT-BPA,FT-BPC">
                  <mba:if test='${topCount eq "4"}'>
			                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="leftPos" value="0"></mba:set>
			       </mba:if>
                        <Panel sepspacing="0" styleclass="PanelStyle_8" top="${topPos}" left="${leftPos}">
                         <Button anchor="AB_PayBillerRq"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle8" type="button" value="account">
                        </Button>
                              <Label id="HeaderLabel112" styleclass="PanelLabel">
                                    <fmt:message key="HomePage.Pay.Biller"/>
                      </Label>
                      <Label id="HeaderLabel112" styleclass="PanelLabel_1">
                                    <fmt:message key="HomePage.Pay.Biller.Sub"/>
                        </Label>
                        <Image id="Headerimage1" imagesrc="payment.png" styleclass="Panel_logo" umeenabled="false" />
                  </Panel>
                  <mba:set var="leftPos" value="${leftPos+dummy}"></mba:set>
	              <mba:set var="topCount" value="${topCount+1}"></mba:set>
                 </mba:menuAccess>
                  
             </mba:if>  
                  
                 <mba:if test='${checkMenu8 eq "1"}'>	
                  <mba:menuAccess menuid="PA-AMOB,PA-CMOB,PA-AMOBVOU,PA-CMOBVOU">
                  <mba:if test='${topCount eq "4"}'>
			                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="leftPos" value="0"></mba:set>
			      </mba:if>
                  <Panel sepspacing="0" styleclass="PanelStyle_9" top="${topPos}" left="${leftPos}" >
                        <Button anchor="AB_AirtimeTopUpRq" id="ML_LOGIN_Button" styleclass="BlockButtonStyle9" type="button" value="account">
                        </Button>
                        <Label id="HeaderLabel112" styleclass="PanelLabel">
                              <fmt:message key="HomePage.Airtime.Top.Up"/> 
                		</Label>
                		<Label id="HeaderLabel112" styleclass="PanelLabel_1">
                            <fmt:message key="HomePage.Airtime.Top.Up.Sub"/> 
                    	</Label>
                    <Image id="Headerimage1" imagesrc="mobile_recharge.png" styleclass="Panel_logo" umeenabled="false" />
                  </Panel>
                  <mba:set var="leftPos" value="${leftPos+dummy}"></mba:set>
	              <mba:set var="topCount" value="${topCount+1}"></mba:set>
                 </mba:menuAccess>
                  
              </mba:if>
                  
                 <mba:if test='${checkMenu9 eq "1"}'>	
                  <mba:menuAccess menuid="">
                  <mba:if test='${topCount eq "4"}'>
			                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="leftPos" value="0"></mba:set>
			       </mba:if> 
                        <Panel sepspacing="0" styleclass="PanelStyle_10" top="${topPos}" left="${leftPos}" >
                              <Button anchor="AB_ContactUsRq"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle10" type="button" value="account">
                        		</Button>
                              <Label id="HeaderLabel112" styleclass="PanelLabel">
                                    <fmt:message key="HomePage.Prepaid.VAS.Vouchers"/>
                  			</Label>
                        	<Label id="HeaderLabel112" styleclass="PanelLabel_1">
                                    <fmt:message key="HomePage.Prepaid.Services.Sub"/> 
                        	</Label>
                        <Image id="Headerimage1" imagesrc="value.png" styleclass="Panel_logo" umeenabled="false" />
                        </Panel>
                        <mba:set var="leftPos" value="${leftPos+dummy}"></mba:set>
	              <mba:set var="topCount" value="${topCount+1}"></mba:set>
                 </mba:menuAccess>
                  
              </mba:if> 
              <mba:if test='${checkMenu10 eq "1"}'>	
                  <mba:menuAccess menuid="">
                  <mba:if test='${topCount eq "4"}'>
			                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="leftPos" value="0"></mba:set>
			       </mba:if> 
                  <Panel sepspacing="0"  styleclass="PanelStyle_11" top="${topPos}" left="${leftPos}" >
                        <Button anchor="AB_OpenAccountRq"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle11" type="button" value="account">
                 </Button>
                        <Label id="HeaderLabel112" left="8%" top="8%" styleclass="PanelLabel">
                              <fmt:message key="HomePage.Remote.Account.Lead"/>
                   </Label>
                  <Label id="HeaderLabel112" left="8%" top="28%" styleclass="PanelLabel_1">
                              <fmt:message key="HomePage.Remote.Account.Lead.Sub"/>
                    </Label>
                    <Image id="Headerimage1" imagesrc="remote_account.png" top="50%" left="65%" styleclass="Panel_logo" umeenabled="false" />
                  </Panel>
                  <mba:set var="leftPos" value="${leftPos+dummy}"></mba:set>
	              <mba:set var="topCount" value="${topCount+1}"></mba:set>
                  </mba:menuAccess>
                  
              </mba:if>
               
                  <mba:if test='${checkMenu11 eq "1"}'>	
                  <mba:menuAccess menuid="R-LOAN">
                  <mba:if test='${topCount eq "4"}'>
			                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
			                   		<mba:set var="topCount" value="0"></mba:set>
			                   		<mba:set var="leftPos" value="0"></mba:set>
			       </mba:if>
                        <Panel sepspacing="0" styleclass="PanelStyle_11" top="${topPos}" left="${leftPos}"  >
                              <Button anchor="AB_LoanLeadRq" id="ML_LOGIN_Button" styleclass="BlockButtonStyle11" type="button" value="account">
                       </Button>
                              <Label id="HeaderLabel112" styleclass="PanelLabel">
                                    <fmt:message key="HomePage.Initiate.Loan.Lead"/>
                        </Label>
                        <Label id="HeaderLabel112" styleclass="PanelLabel_1">
                                    <fmt:message key="HomePage.Initiate.Loan.Lead.Sub"/>
                        </Label>
                        <Image id="Headerimage1" imagesrc="loan_initiation.png" styleclass="Panel_logo" umeenabled="false" />
                        </Panel>
                        <mba:set var="leftPos" value="${leftPos+dummy}"></mba:set>
	          	<mba:set var="topCount" value="${topCount+1}"></mba:set>
                </mba:menuAccess> 
                  
              </mba:if>
                  </Panel>
        
			<Panel id="LPanel" layout="horizontal"  styleclass="finalTab" sepspacing="0" margintop="30">
            
             	  <mba:set var="check1"><mbaParams:menuIdValue menuid="UM-REG,UM-VIEW,UM-EDIT,UM-SUSP,UM-UNLOCK,UM-UNSUSP,UM-DEREG,UM-RESPIN"/></mba:set>
                  <mba:set var="check4"><mbaParams:menuIdValue menuid="WT-A2W,WT-W2A,WT-W2W,WI-BAL"/></mba:set>
                  
                  
                  
            <mba:set var="left" value="0"></mba:set>
                  
            <mba:if test='${check1 eq "1"}'>
				<mba:menuAccess menuid="UM-REG,UM-VIEW,UM-EDIT,UM-SUSP,UM-UNLOCK,UM-UNSUSP,UM-DEREG,UM-RESPIN">
                  
                	<Panel  left="${left}%" styleclass="bottomPanel">
             			
             			<Button anchor="AB_UserMgmtRq" id="ML_LOGIN_Button" valign="middle" bgimagesrc="agent_management.png" bgcolor="#3D4046" styleclass="LowerButton" imageposition="center" type="button" value="account"></Button>
                   
                  	</Panel>
            		<mba:set var="left" value="${leftPos+16}"></mba:set>
                   
				</mba:menuAccess>
			</mba:if> 
			  
	            <Panel left="${left}%" styleclass="bottomPanel">
	          		
	          		<Button anchor="AB_MyProfileRq" id="ML_LOGIN_Button" valign="middle" bgimagesrc="my_profile.png" bgcolor="#3D4046" styleclass="LowerButton"  imageposition="center" type="button" value="account"></Button>                  
	                           
	            </Panel>
	            <mba:set var="left" value="${leftPos+16}"></mba:set>
	            
	            
	            <Panel left="${left}%" styleclass="bottomPanel">
	          		
	          		<Button anchor="AB_ReportsHomePage" id="ML_LOGIN_Button" valign="middle" bgimagesrc="report.png" bgcolor="#3D4046" styleclass="LowerButton" imageposition="center" type="button" value="account"></Button>                  
	                           
	            </Panel>
	            <mba:set var="left" value="${leftPos+16}"></mba:set>
            
            
              <mba:if test='${check4 eq "1"}'>
			  <mba:menuAccess menuid="WT-A2W,WT-W2A,WT-W2W,WI-BAL">
                   <Panel left="${left}%" styleclass="bottomPanel">
                              
                 		<Button anchor="AB_WalletManagement" id="ML_LOGIN_Button"  valign="middle" bgimagesrc="walletmanagement.png" bgcolor="#3D4046" styleclass="LowerButton" imageposition="center"  type="button" value="account"></Button>
                 		
                    	<!--   <Label id="wallet1" styleclass="LowerLabel">
                                    <fmt:message key="Help.WalletManagement"/>
                        </Label>-->
                  </Panel>
                  <mba:set var="left" value="${leftPos+16}"></mba:set>
              </mba:menuAccess>
              </mba:if>
                   
                  <Panel left="${left}%" styleclass="bottomPanel">
                  		<Button anchor="AB_ContactUsRq"  id="ML_LOGIN_Button" valign="middle" bgimagesrc="contact_us.png" bgcolor="#3D4046" styleclass="LowerButton" imageposition="center" type="button" value="account">
                        </Button>
                        
                  </Panel>
                  <mba:set var="left" value="${leftPos+16}"></mba:set>
            
                  <Panel left="${left}%" styleclass="bottomPanel">
                              <Button anchor="AB_HelpPageRq" id="ML_LOGIN_Button"  valign="middle" bgimagesrc="help_home.png" bgcolor="#3D4046" styleclass="LowerButton" imageposition="center" type="button" value="account">
                   </Button>                         
                         
                  </Panel>
                   <mba:set var="left" value="${leftPos+16}"></mba:set>
                   
            </Panel>
			
			                   
    <mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</Viewcontainer>
