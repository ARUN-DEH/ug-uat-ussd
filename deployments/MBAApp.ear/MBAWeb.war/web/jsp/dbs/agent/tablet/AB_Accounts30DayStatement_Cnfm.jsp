<%@ include file="AB_IncludeImports.jsp" %>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 

<Viewcontainer id="AB_Accounts30DayStatement_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Accounts"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
    	<jsp:param name="isSubMenu" value="N" />
	</jsp:include>
	
	<Panel id="30DSConfirmationPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="30DSConfirmationLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Accounts.30DayStatement"/>
		</Label>
		
		<Panel id="30DSConfirmationPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="30DSConfirmationPanel3" styleclass="TransactionPanelStyle_Account12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_3.png" umeenabled="false" />
			</Panel>
				<Panel id="error">
			<%@ include file="AB_Error.jsp"%>
			</Panel>   	
			
			<Panel halign="center" id="30DSConfirmationPanel4" layout="vertical"  sepspacing="0" styleclass="Migration_Acc8"  >
				
				<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="30DSConfirmationLabel2" styleclass="Label_Components">
						<fmt:message key="Accounts.SelectedAccount"/>
                	</Label>
                	<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
                	<Label id="30DSConfirmationLabel3" styleclass="Label_Components">
						<mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/>
                	</Label>
				</Panel>
			
	        	<Panel  styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="30DSConfirmationLabel4" styleclass="Label_Components">
						<fmt:message key="OTP"/>
                	</Label>
                	<Input id="OTP" styleclass="Migration_Acc9"  maxlength="5" type="password" />
				</Panel>
				
				<mba:set var="fromDate"><mbaParams:decrementDate dateDiff="30" dateFormat="yyyy-MM-dd"/></mba:set>
				<Input type="text" id="FROMDATE" value="${fromDate}" hidden="1"/>
				
				<jsp:useBean id="now" class="java.util.Date" />
				<mba:set var="toDate"><fmt:formatDate value ="${now}" pattern="yyyy-MM-dd"/></mba:set>
				<Input type="text" id="TODATE" value="${toDate}" hidden="1"/>
				
			</Panel>
			
			<Panel halign="center" sepspacing="15" styleclass="Migration_Acc15" layout="Horizontal" valign="middle" >
		    	
		    	<Panel styleclass="Migration_Acc16">
					<Label id="30DSConfirmationLabel5" styleclass="30DSMessage1">
						<fmt:message key="Message.a"/>
					</Label>
					<Label id="30DSConfirmationLabel6"  styleclass="Migration_Acc17">
						<fmt:message key="Message.b"/>
					</Label>
				</Panel>
				
				<Panel styleclass="Migration_Acc19" halign="center">
					<Panel styleclass="Migration_Acc20"  >
						<Input  id="EmailCheckBox" type="checkbox"  styleclass="Migration_Acc21" imageon="red1.png" imageoff="icon1.png" value="1"/>
						<Label id="30DSConfirmationLabel7"  styleclass="Migration_Email">
							<fmt:message key="Message.Email"/>
						</Label>
					</Panel>
				</Panel>

				<Panel  styleclass="Migration_Acc16"  >
					<Input id="Email"   styleclass="Migration_Acc22" halign="left" maxlength="50" placeholder="" type="text"/>
				</Panel>
				
				
				
			</Panel>
			
           	<Panel layout="horizontal" id="30DSConfirmationPanel5" styleclass="Migration_CR13" sepspacing="12">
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
</mba:otherwise>
</mba:choose>
