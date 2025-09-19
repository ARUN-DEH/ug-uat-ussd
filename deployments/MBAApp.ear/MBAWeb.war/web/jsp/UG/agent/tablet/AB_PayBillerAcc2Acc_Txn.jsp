<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_PayBillerAcc2Acc_Txn" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
		
	<mba:set var="title"><fmt:message key="HomePage.Pay.Biller"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="PBPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >	
	
		<Label styleclass="HeaderLabel" id="PBLabel1" sepspacing="0">
			<fmt:message key="PayBiller.Acc2Acc"/>
		</Label>
				
		<Panel id="PBPanel1" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="LPanel"  styleclass="TransactionPanelStyle_PB">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_2.png" umeenabled="false"/>
        	</Panel>
        	
        	<%@ include file="AB_Error.jsp"%>      	
        	        	
        	<Panel halign="center" id="PBPanel3" layout="vertical"  sepspacing="0" styleclass="Migration_CR3"  >
        	        		
			<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
				<Label   id="PBLabel2" styleclass="Label_Components" >
					<fmt:message key="PayBiller.FromAccount"/>
                </Label>
                <Select id="FromAccount"  styleclass="Migration_Acc11" fontsize="15" placeholder="Select" viewmode="picker"  >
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
			
			<Panel  styleclass="Migration_CR11" layout="horizontal"  sepspacing="10">
				<Label   id="PBLabel3"  styleclass="Label_Components">
					<fmt:message key="PayBiller.ListOfBillers"/>
                </Label>
              <Select id="Billers" fontsize="15"  placeholder="Select"  viewmode="picker" styleclass="Migration_Acc11">
              <Option value="-1"><fmt:message key="Select.Select"/></Option>
              			<mba:forEach items="${ValueObject6}" var="billers">
		                	<mba:set var="biller"><mbaParams:value key="Billers"/></mba:set>
		                	<Option value="<mba:out value="${billers.billerId}"/>"
		                		<mba:if test='${billers eq billers.billerId}'>
									selected="1"
								</mba:if>	
		    	            ><mba:out value="${billers.billerName}"/></Option>
	        	    </mba:forEach>   
            	</Select>
            	
           </Panel>			
			<Panel styleclass="Migration_CR11" layout="horizontal" >
				<Label  id="PBLabel4" styleclass="Label_Components">
					<fmt:message key="PayBiller.BillerReference"/>
                </Label>
                <Input id="BID" value="<mbaParams:value key="BID"/>"  styleclass="Migration_LO2" maxlength="25"  type="text"   />
			</Panel>
			
			<Panel styleclass="Migration_CR11" layout="horizontal" >
				<Label  id="PBLabel5" styleclass="Label_Components">
					<fmt:message key="PayBiller.BillAmount"/>
                </Label>
                
                <Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
                <Input id="Amount" styleclass="Migration_CD4" value="<mbaParams:value key="Amount"/>" maxlength="15"  type="number"  />
			</Panel>
			
			<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
					
		</Panel>
						
		    <Panel layout="horizontal" id="Button_Panel" styleclass="Migration_CR13" sepspacing="12"  >
				<Button value="Back"   styleclass="Button_All"  id="BackButton"  type="submit">
      				<fmt:message key="Button.Back"/>
      			</Button>
				<Button value="Continue"  id="ContinueButton" styleclass="Button_All"   type="submit">
      				<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel"  id="CancelButton" styleclass="Button_Cancel"  type="submit">
      			<fmt:message key="Button.Cancel"/>
      			</Button>         
			</Panel>
		
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>
