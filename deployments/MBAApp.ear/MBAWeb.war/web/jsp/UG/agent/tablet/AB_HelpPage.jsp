<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_HelpPage" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
 
	<mba:set var="title"><fmt:message key="HomePage.Help"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
    	<jsp:param name="isSubMenu" value="Y" />
	</jsp:include>
		
	<Panel id="HelpPanel1"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		
		<Panel halign="center" id="HelpPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel  halign="left" id="LPanel"  styleclass="TransactionPanelStyle_WM">
				<Label styleclass="HelpPageLabel" id="Helplabel">
					<fmt:message key="Help.Msg"/>
				</Label>
        	</Panel>
        	        	
        	<Panel halign="center" id="HelpPanel3" layout="horizontal"   sepspacing="0" styleclass="Migration_H4"  >       	
      
				<Panel   sepspacing="5" layout="vertical" styleclass="Migration_H5"  >
			 		<Panel layout="horizontal"  styleclass="Migration_CR11" >
		        		<Button id="CashDeposit" type="submit" value="Continue"    styleclass="Button_all_help">
                     		<fmt:message key="Help.CashDeposit"/>
                     	</Button>
					</Panel>
			 		<Panel layout="horizontal"  styleclass="Migration_CR11" >
		        		<Button id="CashWithdrawal" type="submit" value="Continue"  styleclass="Button_all_help">
                     		<fmt:message key="Help.CashWithdrawal"/>
                     	</Button>
					</Panel>
					<Panel layout="horizontal"  styleclass="Migration_CR11" >
		         		<Button id="Accounts" type="submit" value="Continue"  styleclass="Button_all_help">
                     		<fmt:message key="Help.Accounts"/>
                     	</Button>
					</Panel>
			
					<Panel layout="horizontal"  styleclass="Migration_CR11" >
		        		<Button id="Transfers" type="submit" value="Continue"  styleclass="Button_all_help">
                    		<fmt:message key="Help.Transfers"/>
                    	</Button>
					</Panel>
			
					<Panel layout="horizontal"  styleclass="Migration_CR11" >
		        		<Button id="Vouchers" type="submit" value="Continue"  styleclass="Button_all_help">
                     		<fmt:message key="Help.Vouchers"/>
                     	</Button>
					</Panel>
					<Panel layout="horizontal"  styleclass="Migration_CR11" >
		        		<Button id="AirtimeTopUp" type="submit" value="Continue"  styleclass="Button_all_help">
                     		<fmt:message key="Help.AirtimeTopUp"/>
                     	</Button>
					</Panel>
					
					<Panel layout="horizontal"  styleclass="Migration_CR11">
		         		<Button id="BillPayment" type="submit" value="Continue"  styleclass="Button_all_help">
                     		<fmt:message key="Help.BillPayment"/>
                    	</Button>
					</Panel> 
			
			    </Panel>
				<Panel   sepspacing="5" layout="vertical"  styleclass="Migration_H5">
			  
					
			 
			  	 	<Panel layout="horizontal" styleclass="Migration_CR11">
		         		<Button id="UserManagement" type="submit" value="Continue"  styleclass="Button_all_help">
                     		<fmt:message key="Help.UserManagement"/>
                    	</Button>
					</Panel>
			
					<Panel layout="horizontal"  styleclass="Migration_CR11">
		        		<Button id="MyProfile" type="submit" value="Continue"  styleclass="Button_all_help">
                     		<fmt:message key="Help.MyProfile"/>
                    	</Button>
					</Panel>
					
			 		<Panel layout="horizontal"  styleclass="Migration_CR11">
		       			<Button id="WalletManagement" type="submit" value="Continue"  styleclass="Button_all_help">
                    		<fmt:message key="Help.WalletManagement"/>
                    	</Button>
					</Panel>
					
					<Panel layout="horizontal"  styleclass="Migration_CR11">
		        		<Button id="CustomerRegistration" type="submit" value="Continue"  styleclass="Button_all_help">
                    		<fmt:message key="Help.CustomerRegistration"/>
                    	</Button>
					</Panel>
					
					<Panel layout="horizontal"  styleclass="Migration_CR11">
		        		<Button id="LeadOrigination" type="submit" value="Continue"  styleclass="Button_all_help">
                    		<fmt:message key="Help.LeadOrigination"/>
                    	</Button>
					</Panel>
					
					<Panel layout="horizontal"  styleclass="Migration_CR11">
		        		<Button id="Reports" type="submit" value="Continue"  styleclass="Button_all_help">
                    		<fmt:message key="Help.Reports"/>
                    	</Button>
					</Panel>
					
					<Panel layout="horizontal"  styleclass="Migration_CR11">
		        		<Button id="ContactUs" type="submit" value="Continue"  styleclass="Button_all_help">
                    		<fmt:message key="Help.ContactUs"/>
                    	</Button>
					</Panel>
					
				</Panel>
			</Panel>
		</Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</Viewcontainer>
