 <%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_AirtimeCash2MobVoucherTopUp_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp">
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="CTMVoucherTxnPanel1"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="CTMVoucherTxnLabel1" sepspacing="0" styleclass="Headerlabel">
			<fmt:message key="Airtime.Cash2MobVoucher"/>
		</Label>

		<Panel id="CTMVoucherTxnPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="CTMVoucherTxnPanel3" styleclass="TransactionPanelStyle_Airtime12">
				<Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_1.png" umeenabled="false"/>
			</Panel>
	       
	        <%@ include file="AB_Error.jsp"%>
			
			<Panel halign="center" id="CTMVoucherTxnPanel4" layout="vertical" top="25%" sepspacing="0" styleclass="form_details">
	
				<Panel height="12%" layout="horizontal" sepspacing="10">
					<Label id="CTMVoucherTxnLabel2" styleclass="Label_Components">
						<fmt:message key="Airtime.MNO"/>
                	</Label>
                
                	<Select id="MNO" fontsize="15" placeholder="Select" viewmode="picker" width="48%">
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
					
				<Panel height="12%" layout="horizontal" sepspacing="10">
					<Label id="CTMVoucherTxnLabel3" styleclass="Label_Components">
						<fmt:message key="Airtime.MobileNo"/>
                	</Label>
                	
                	<Label id="CTMDirectTxnLabel6" styleclass="Label_Components_one">
				    	<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
			    	
                	<Input id="BeneficiaryMobileNo" value="<mbaParams:value key="BeneficiaryMobileNo"/>" autofocus="0" borderstyle="rounded" fontsize="15" left="55%" maxlength="10" placeholder="" type="number" width="40%"/>
				</Panel>
					
				<Panel height="12%" layout="horizontal" sepspacing="10">
		        	<Label id="CTMVoucherTxnLabel4" styleclass="Label_Components">
				    	<fmt:message key="Airtime.AirtimeValue"/>
			    	</Label>
			    	
			    	<Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    
			     	<Select id="Amount" fontsize="15" placeholder="Select" viewmode="picker" width="38%">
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
			
			<Panel layout="horizontal" id="CTMVoucherTxnPanel5" left="35%" top="85%" sepspacing="12">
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