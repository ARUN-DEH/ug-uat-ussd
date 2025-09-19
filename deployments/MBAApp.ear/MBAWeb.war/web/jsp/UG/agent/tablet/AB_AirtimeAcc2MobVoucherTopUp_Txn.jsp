<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_AirtimeAcc2MobVoucherTopUp_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="ATMVoucherTxnPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
		<Label id="ATMVoucherTxnLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Airtime.Acc2MobVoucher"/>
		</Label>

		<Panel id="ATMVoucherTxnPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="ATMVoucherTxnPanel3" styleclass="TransactionPanelStyle_Airtime12">
				<Image left="9%" top="3%" id="Headerimage1" imagesrc="step4_2.png" umeenabled="false"/>
			</Panel>
	   		
	   		<%@ include file="AB_Error.jsp" %> 
			
			<Panel halign="center" id="ATMVoucherTxnPanel4" layout="vertical" top="25%"  sepspacing="0" styleclass="form_details">
	
	        	<Panel height="10%" layout="horizontal" sepspacing="10">
					<Label textalignment="left" id="ATMVoucherTxnLabel2" styleclass="Label_Components">
						<fmt:message key="Transfer.FromAccount"/>
                	</Label>
                
                	<Select id="FromAccount"  width="48%" fontsize="15" placeholder="Select" viewmode="picker"  >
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
					
				<Panel height="10%" layout="horizontal" sepspacing="10" >
					<Label textalignment="left" id="ATMVoucherTxnLabel3" styleclass="Label_Components">
						<fmt:message key="Airtime.MNO"/>
                	</Label>
                
                	<Select id="MNO" fontsize="15"  placeholder="Select" viewmode="picker" width="48%">
	                	<Option value="-1"><fmt:message key="Select.Select"/></Option>
    	            	<mba:forEach items="${ValueObject7}" var="wname">
        	          		<mba:set var="walletName"><mbaParams:value key="MNO"/></mba:set>
            	      		<Option value="<mba:out value="${wname.name}"/>" 
                	  		<mba:if test='${walletName eq wname.name}'>
                  				selected="1" 
                  			</mba:if>	
                  			><mba:out value="${wname.name}"/></Option>
                  		</mba:forEach>
                	</Select>
				</Panel>
					
				<Panel height="10%" layout="horizontal" sepspacing="10">
					<Label textalignment="left" id="ATMVoucherTxnLabel4" styleclass="Label_Components">
						<fmt:message key="Airtime.MobileNo"/>
                	</Label>
                	<Label id="VTCTxnLabel7" styleclass="Label_Components_one">
						<mba:out value="${COUNTRY_CODE}"/>
					</Label>
					<Input id="BeneficiaryMobileNo" value="<mbaParams:value key="BeneficiaryMobileNo"/>" styleclass="Input_Style" maxlength="10" type="number" width="40%"/>
				</Panel>
					
				<Panel  height="10%" layout="horizontal" sepspacing="10">
		        	<Label id="ATMVoucherTxnLabel5" styleclass="Label_Components">
				    	<fmt:message key="Airtime.AirtimeValue"/>
			    	</Label>
			    	
			    	<Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    
			     	<Select id="Amount" fontsize="15"  placeholder="Select" viewmode="picker" width="38%">
                		<mba:forEach items="${ValueObject10}" var="amounts">
	                		<mba:set var="amount"><mbaParams:value key="Amount"/></mba:set>
	                		<Option value="<mba:out value="${amounts.name}"/>"
	                		<mba:if test='${amount eq amounts.name}'>
								selected="1"
							</mba:if>	
	    	            	><mba:out value="${amounts.name}"/></Option>
	        	    	</mba:forEach>   
            		</Select>  
				
					<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
				
				</Panel>
			</Panel>
					
           	<Panel layout="horizontal" id="ATMVoucherTxnPanel5" left="30%" top="85%" sepspacing="12">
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