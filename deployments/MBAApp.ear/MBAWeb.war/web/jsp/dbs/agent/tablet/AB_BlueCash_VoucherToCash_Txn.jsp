<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${VOUCHER_COUNT ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_BlueCash_VoucherToCash_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">
   
	<mba:set var="title"><fmt:message key="HomePage.Vouchers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="VTCTxnPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="VTCTxnLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="BlueCash.VoucherToCash"/>
		</Label>
		 
		<Panel id="VTCTxnPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="VTCTxnPanel3"  styleclass="TransactionPanelStyle_5">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_1.png" umeenabled="false"/>
        	</Panel>
        	
             	
	       <Panel id="dummy" >
			<%@ include file="AB_Error.jsp"%> 
			</Panel>
        	
			<Panel halign="center" id="VTCTxnPanel4" layout="horizontal"  sepspacing="0" styleclass="Migration_T10">       	
		      
					 <Panel  sepspacing="10" layout="vertical" styleclass="Migration_T11">
					 
					 	<Panel layout="horizontal" styleclass="Migration_Acc4">
				        	<Label id="VTCTxnLabel2" styleclass="Label_DM2">
						    	<fmt:message key="BlueCash.BeneficiaryDetails"/>
					    	</Label>
						</Panel>
					
					 	<Panel layout="horizontal" styleclass="Migration_Acc4">
				        	<Label id="VTCTxnLabel3" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.BeneficiaryName"/>
					    	</Label>
					    	<Input id="BeneficiaryName" value="<mbaParams:value key="BeneficiaryName"/>" styleclass="Migration_CD4" maxlength="50" type="text"/>  
						</Panel>
					
						<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Acc4">
				        	<Label id="VTCTxnLabel4" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.BeneficiaryIdType"/>
					    	</Label>
					    	<Select id="BIDType" fontsize="15" placeholder="Select" viewmode="picker"  width="40%">
		                		<mba:forEach items="${ValueObject8}" var="idt">
	                				<mba:set var="idtype"><mbaParams:value key="BIDType"/></mba:set>
	                				<Option id="abc" value="<mba:out value="${idt.name}"/>"
	                					<mba:if test='${idtype eq idt.name}'>
											selected="1"
										</mba:if>	
	    	            			><mba:out value="${idt.description}"/></Option>
	        	    			</mba:forEach>     
		            		</Select>
		            	</Panel>	  
						
					</Panel>
					
					<Panel   sepspacing="10" layout="vertical" styleclass="Migration_V10">
						
						<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Acc4">
				        	<Label id="VTCTxnLabel5" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.BeneficiaryID"/>
					    	</Label>
					     	<Input id="BeneficiaryID" value="<mbaParams:value key="BeneficiaryID"/>" styleclass="Migration_CD4" maxlength="25" type="text" />  
						</Panel>				
					
						<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Acc4">
				        	<Label id="VTCTxnLabel6" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.BeneficiaryMobile"/>
					    	</Label>
					    	<Label id="VTCTxnLabel7" styleclass="Label_Components_One">
						    	<mba:out value="${COUNTRY_CODE}"/>
					    	</Label>
					    	<Input id="BeneficiaryMobileNo" value="<mbaParams:value key="BeneficiaryMobileNo"/>" styleclass="Migration_CD5" maxlength="10" type="number" /> 
						</Panel>
					
						<Panel layout="horizontal" styleclass="Migration_Acc4">
				        	<Label id="VTCTxnLabel8" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.VoucherCode"/>
					    	</Label>
					    	<Input id="VoucherCode" value="<mbaParams:value key="VoucherCode"/>" styleclass="Migration_CD4" maxlength="15" type="number" /> 
						</Panel>
						
					</Panel>
			</Panel>
          	<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
			<Panel halign="center" sepspacing="15" styleclass="Migration_V3">
		        
		        <Panel styleclass="Migration_Acc20">
		        	<mba:set var="selected"><mbaParams:value key="IDProof"/></mba:set>
  						<mba:set var="chk" value="0"></mba:set> 
  						<mba:if test="${selected eq '1'}">
  						<mba:set var="chk" value="1"></mba:set>
   						</mba:if>
					<Input id="IDProof" type="checkbox" checked="${chk}" styleclass="Migration_Acc21" imageon="red1.png" imageoff="icon1.png" value="YES" />
					<Label  styleclass="Migration_V4" id="VTCTxnLabel9" >
						<fmt:message key="BlueCash.IDProof"/>
					</Label>
				</Panel>
			
			</Panel>
					
			<Panel layout="horizontal" id="VTCTxnPanel5" styleclass="Migration_CR4" sepspacing="12">
               	  <Button value="Continue" id="ContinueButton" styleclass="Button_All"  type="submit">
                     <fmt:message key="Button.Continue"/>
                  </Button>
                  <Button value="Cancel" id="CancelButton" styleclass="Button_Cancel"  type="submit">
                     <fmt:message key="Button.Cancel"/>
                  </Button>
            </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>
</mba:otherwise>
</mba:choose>
