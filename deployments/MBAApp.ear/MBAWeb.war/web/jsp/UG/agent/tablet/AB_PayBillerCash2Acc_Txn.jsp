<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_PayBillerCash2Acc_Txn" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Pay.Biller"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="PBPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0">	
	
		<Label styleclass="HeaderLabel" id="PBLabel1" sepspacing="0" >
			<fmt:message key="PayBiller.Cash2Acc"/>
		</Label>
				
		<Panel id="PBPanel1" sepspacing="0" styleclass="TransactionPanelStyle123">		
			
			<Panel id="LPanel" styleclass="TransactionPanelStyle_PB">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_1.png" umeenabled="false"/>
        	</Panel>
        	    
        	    <%@ include file="AB_Error.jsp"%>      	      	        	
        	
        	<Panel halign="center" id="PBPanel2" layout="vertical"   sepspacing="0" styleclass="Migration_CR3"  >			
				<Panel  styleclass="Migration_CR11" layout="horizontal"   sepspacing="10">
					<Label styleclass="Label_Components"  id="PBLabel2"  >
						<fmt:message key="PayBiller.ListOfBillers"/>
                	</Label>
              		<Select id="BID" fontsize="15"  placeholder="Select"  viewmode="picker" styleclass="Migration_Acc11">
              			<mba:forEach items="${ValueObject6}" var="billers">
		                	<mba:set var="biller"><mbaParams:value key="BID"/></mba:set>
		                	<Option value="<mba:out value="${billers.billerId}"/>"
		                		<mba:if test='${biller eq billers.billerId}'>
									selected="1"
								</mba:if>	
		    	            ><mba:out value="${billers.billerName}"/></Option>
	        	    	</mba:forEach>   
            		</Select>
				</Panel>
							
				<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
					<Label styleclass="Label_Components" id="PBLabel3" >
						<fmt:message key="PayBiller.BillerReference"/>
                	</Label>
                	<Input id="CONID" value="<mbaParams:value key="CONID"/>" styleclass="Migration_LO2" maxlength="25" type="text" />
				</Panel>
				
				<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10" >
					<Label styleclass="Label_Components" id="PBLabel4" >
						<fmt:message key="PayBiller.MobileNo"/>
                	</Label>
                	<Label id="CTVTxnLabel6" styleclass="Label_Components_one">
						<mba:out value="${COUNTRY_CODE}"/>
					</Label>
                 	<Input id="DepositorMobileNo" value="<mbaParams:value key="DepositorMobileNo"/>" maxlength="10" styleclass="Migration_CD4" type="number" />  
				</Panel>
				
				<!-- <Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
					<Label styleclass="Label_Components" id="PBLabel3" >
						<fmt:message key="PayBiller.CustomerReference"/>
                	</Label>
                	<Input id="CustRef_txt" value="<mbaParams:value key="CustRef_txt"/>" styleclass="Migration_LO2" maxlength="25" type="text" />
				</Panel> -->
				
				<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
					<Label styleclass="Label_Components" id="PBLabel5" >
						<fmt:message key="PayBiller.BillAmount"/>
                	</Label>
                	<Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
                	
                	<Input id="Amount" value="<mbaParams:value key="Amount"/>" styleclass="Migration_CD4"  maxlength="15"  type="number"  />
				
					<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
				
				</Panel>
				
			</Panel>			
		    <Panel layout="horizontal" id="Button_Panel" styleclass="Migration_CR4" sepspacing="12">
            	<Button value="Continue" id="ContinueButton" styleclass="Button_All"  type="submit">
                	<fmt:message key="Button.Continue"/>
            	</Button>
           		<Button value="Cancel"   id="CancelButton" styleclass="Button_Cancel"  type="submit">
                	<fmt:message key="Button.Cancel"/>
            	</Button>
        	</Panel>
   		</Panel>
	</Panel>
 
<mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</Viewcontainer>
