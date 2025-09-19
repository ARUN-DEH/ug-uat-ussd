<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_AirtimeCash2MobDirectTopUp_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="CTMDirectCnfmPanel1"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="CTMDirectCnfmLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Airtime.Cash2MobDirect"/>
		</Label>

		<Panel id="CTMDirectCnfmPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="CTMDirectCnfmPanel3" styleclass="TransactionPanelStyle_Airtime12">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
			</Panel>
	        
	        <%@ include file="AB_Error.jsp" %>
	        
	        <Panel halign="center" id="CTMDirectCnfmPanel4" layout="vertical"  sepspacing="0" styleclass="Migration_Acc8">
	        
				<Panel styleclass="Migration_T2" layout="horizontal" sepspacing="10">
					<Label textalignment="left" id="CTMDirectCnfmLabel2" styleclass="Label_Components">
						<fmt:message key="Airtime.MNO"/>
                	</Label>
               	
                	 <mba:set var="MNO"><mbaParams:value key="MNO"/></mba:set>
						<mba:forEach items="${ValueObject7}" var="mno">
						<mba:if test="${mno.name eq MNO}">
                    		<Label id="WMLabel6" styleclass="Label_Components">
					    		<mba:out value="${mno.description}"/>
                    		</Label>
                    	</mba:if>
						</mba:forEach>
				</Panel>
			
				<Panel styleclass="Migration_T2" layout="horizontal" sepspacing="10">
					<Label textalignment="left" id="CTMDirectCnfmLabel4" styleclass="Label_Components">
						<fmt:message key="Airtime.MobileNo"/>
                	</Label>
               		<Label id="ATMDirectCnfmLabel8" styleclass="Label_Components_one">
				    	<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
                	<Label id="ATMDirectCnfmLabel9" styleclass="Label_Components_Two">
						<mbaParams:value key="BeneficiaryMobileNo"/>
                	</Label> 
				</Panel>
			
				<Panel  styleclass="Migration_T2" layout="horizontal" sepspacing="10">
		        	<Label id="CTMDirectCnfmLabel6" styleclass="Label_Components">
				    	<fmt:message key="Airtime.AirtimeValue"/>
			    	</Label>
			    	
			    	<Label id="CTMDirectTxnLabel5" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    	
			     	<Label id="CTMDirectCnfmLabel7" styleclass="Label_Components_Two">
						<mbaParams:value key="Amount"/>
                	</Label>
				</Panel>
			</Panel>	
				
			<Panel halign="center" sepspacing="15" styleclass="Migration_Acc10" layout="Horizontal">
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
			 
           	<Panel layout="horizontal" id="CTMDirectCnfmPanel5" styleclass="Migration_CR13" sepspacing="12">
           		<Button value="Back" styleclass="Button_All" id="BackButton" type="submit">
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
