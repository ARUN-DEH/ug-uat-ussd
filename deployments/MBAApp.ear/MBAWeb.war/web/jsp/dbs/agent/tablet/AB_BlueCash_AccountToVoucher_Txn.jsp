<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_BlueCash_AccountToVoucher_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Vouchers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="ATVTxnPanel1"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="ATVTxnLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="BlueCash.AccountToVoucher"/>
		</Label>

		<Panel id="ATVTxnPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="ATVTxnPanel3" styleclass="TransactionPanelStyle_5">
				<Image styleclass="Migration_CR2" id="Headerimage1" imagesrc="step4_2.png" umeenabled="false"/>
			</Panel>
			<Panel id="dummy">
			<%@ include file="AB_Error.jsp"%> 
			</Panel>
			<Panel halign="center" id="ATVTxnPanel4" layout="vertical"  sepspacing="0" styleclass="Migration_CR3">
	
				<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
					<Label id="ATVTxnLabel2" styleclass="Label_Components">
						<fmt:message key="BlueCash.FromAccount"/>
                	</Label>
              		
              		<Select id="FromAccount"  styleclass="Migration_T5" fontsize="15" placeholder="Select" viewmode="picker"  >
                		<mba:forEach items="${sessionScope.AccountsVO}" var="accounts">
	                		<mba:set var="account"><mbaParams:value key="FromAccount"/></mba:set>
	                		<Option value="<mba:out value="${accounts.key}"/>"
	                			<mba:if test='${account eq accounts.value.acctIndex}'>
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${accounts.value.maskedAcctNumber}"/></Option>
	        	    	</mba:forEach>   
            		</Select> 
				</Panel>
	
				<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
					<Label id="ATVTxnLabel3" styleclass="Label_Components">
						<fmt:message key="BlueCash.BeneficiaryMobile"/>
                	</Label>
                 	<Label id="ATVTxnLabel4" styleclass="Label_Components_One">
				    	<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
                	<Input id="BeneficiaryMobileNo" value="<mbaParams:value key="BeneficiaryMobileNo"/>" styleclass="Migration_V1"  maxlength="8" type="number" />
				</Panel>
			
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CR11">
		        	<Label id="ATVTxnLabel5" styleclass="Label_Components">
				    	<fmt:message key="BlueCash.VoucherAmt"/>
			    	</Label>
			    
			     	<Label id="ATVTxnLabel6" styleclass="Label_Components_One">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    	<Input id="Amount" value="<mbaParams:value key="Amount"/>" styleclass="Migration_V2" maxlength="17"  type="number" />  
				
					<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
				
				</Panel>
			</Panel>
			
			<Panel halign="center" sepspacing="15" styleclass="Migration_V3">
		    	<Panel styleclass="Migration_Acc20"  >
		    		<mba:set var="selected"><mbaParams:value key="Charges"/></mba:set>
  						<mba:set var="chk" value="0"></mba:set> 
  						<mba:if test="${selected eq '1'}">
  						<mba:set var="chk" value="1"></mba:set>
   						</mba:if>
					<Input id="Charges" type="checkbox" checked="${chk}" styleclass="Migration_Acc21" imageon="red1.png" imageoff="icon1.png" value="YES" />
					<Label  id="ATVTxnLabel7" styleclass="Migration_V4">
						<fmt:message key="BlueCash.Charges"/> 
					</Label>
				</Panel>
			</Panel>
					
       		<Panel layout="horizontal" id="ATVTxnButton1" styleclass="Migration_CR13" sepspacing="12">
                <Button value="Back" id="BackButton" styleclass="Button_All" type="submit">
                	<fmt:message key="Button.Back"/>
                </Button>
                <Button value="Continue" id="ContinueButton" styleclass="Button_All" type="submit">
                    <fmt:message key="Button.Continue"/>
                </Button>
                <Button value="Cancel" id="CancelButton" styleclass="Button_Cancel" type="submit">
                    <fmt:message key="Button.Cancel"/>
                </Button>         
            </Panel>
            
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</Viewcontainer>