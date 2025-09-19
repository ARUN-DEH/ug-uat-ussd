<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_WalletManagementA2W_Txn" layout="vertical" stylesheet="AB_android_tablet_styles">
    <Panel id="MainPanel" layout="vertical" styleclass="MainPanelStyle">
	    <%@ include file="AB_Header.jsp"%>

	    <Panel layout="horizontal" styleclass="SubHeaderPanelStyle1111">
		    <Label fontcolor="#2A4756" fontsize="18" id="HeaderLabel112" left="1%" valign="middle">
			  <fmt:message key="HomePage.WM.A2W"/>
		    </Label>
	    </Panel>

	    <Panel halign="center" id="LoginPanel" layout="vertical" sepspacing="2" styleclass="TransactionPanelStyle">
		    <Panel bgcolor="#E6E6E6" halign="center" id="LPanel" layout="horizontal" styleclass="TransactionPanelStyle_1CD">
			    <%@ include file="AB_Cash_BreadCrumb_Step1.jsp"%>
		    </Panel>
		      <Panel halign="center" height="10%" layout="horizontal" left="2%" top="27%" width="100%">
			      <Label fontcolor="#FFFFFF" fontsize="17" fontstyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
				      <fmt:message key="WM.FromAccount"/>
                  </Label>
                  <Label fontcolor="#FFFFFF" fontsize="17" fontstyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
			          <mba:out value="${ValueObject1.currency}"/> 
                  </Label>
              </Panel>

		    <Panel halign="center" height="10%" layout="horizontal" left="2%" top="37%" width="100%">
			    <Label fontcolor="#FFFFFF" fontsize="17" fontstyle="normal" id="HeaderLabel112" left="2%" top="10%" valign="middle">
				    <fmt:message key="WM.MyRemarks"/>
			    </Label>
			    <Input id="MyRemarks" autofocus="0" borderstyle="rounded" fontsize="8" left="28%" maxlength="50" name="input" placeholder="" type="text" width="23%" />
			  
		    </Panel>

		    <Panel halign="center" height="10%" layout="horizontal" left="2%" top="47%" width="100%">
			    <Label fontcolor="#FFFFFF" fontsize="17" fontstyle="normal" id="HeaderLabel112" left="2%" top="10%" valign="middle">
				    <fmt:message key="WM.ToWallet"/>
			    </Label>
			       
		    </Panel>

		    <Panel halign="center" height="10%" layout="horizontal" left="2%" top="57%" width="100%">
			    <Label fontcolor="#FFFFFF" fontsize="17" fontstyle="normal" id="HeaderLabel112" left="2%" top="10%" valign="middle">
			    	<fmt:message key="CashDepositTxn.BeneficiaryMobileNo"/>
			    </Label>
			    <Input id="BeneficiaryMobileNo" autofocus="0" borderstyle="rounded" fontsize="8" left="28%" maxlength="10" name="input" placeholder="" type="text" width="23%" />
		    </Panel>
		    <Panel halign="center" height="10%" layout="horizontal" left="2%" top="67%" width="100%">
			    <Label fontcolor="#FFFFFF" fontsize="17" fontstyle="normal" id="HeaderLabel112" left="2%" top="10%" valign="middle">
				    <fmt:message key="CashDepositTxn.Amount"/>
			    </Label>
			    <Label fontcolor="#FFFFFF" fontsize="17" fontstyle="normal" id="HeaderLabel112" left="28%" top="10%" valign="middle">
			        <fmt:message key="CashDepositTxn.Currency"/>
                </Label>
                <Input id="Amount" autofocus="0" borderstyle="rounded" fontsize="15" left="40%" maxlength="17" name="input" placeholder="" type="text" width="11%" />
            </Panel>
		
		    <Panel halign="center" height="8%" layout="horizontal" left="2%" sepspacing="35" top="90%" width="100%">
			     <Button value="Continue" type="submit" bgcolor="#BDBDBD" border="5" bordercolor="#000000" fontcolor="#E1E1E1" fontsize="17" fontstyle="normal" id="HeaderLabel112" left="34%" styleclass="Button_all" valign="middle" width="18%">
				     <fmt:message key="Button.Continue"/>
			     </Button>
			     <Button value="Cancel" type="submit" bgcolor="#BDBDBD" border="5" bordercolor="#000000" fontcolor="#E1E1E1" fontsize="17" fontstyle="normal" id="Cancel" left="60%" styleclass="Button_all" valign="middle" width="18%">
				     <fmt:message key="Button.Cancel"/>
			     </Button>
		    </Panel>
	    </Panel>
    </Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>	
</Viewcontainer>