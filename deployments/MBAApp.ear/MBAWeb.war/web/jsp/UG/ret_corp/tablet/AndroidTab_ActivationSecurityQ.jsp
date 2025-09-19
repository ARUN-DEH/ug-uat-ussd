<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ActivationSecurityQ" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
            <%@ include file="AndroidTab_HeaderNonLoggedin.jsp" %>


		<Panel id="AcOpDet_PNL_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">


			
			  		<%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>

			
			<!-- Right Panel Top -->
			<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
			
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help />
				</Panel>
			
				<!-- Panel for Welcome text -->
				
				<Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
					
					<Label styleclass="Login_BoldLabel1" >
						<mba:message key="ActSecQ.WelcomeLabel"/>
					</Label>
					<Label styleclass="Login_BoldLabel2">
					        <mba:message key="ActSecQ.WelcomeLabel1"/>
					</Label>
				
				</Panel>
				
				<!-- Popup bottom panel -->
			<Panel id="PopupPanel" layout="vertical"  styleclass="Login_PopupBox" bgimagesrc="popup_bg.png" sepspacing="0">
					
					<!-- Panel for 1st label -->
			<Panel id="Panel1"  styleclass="Login_Panel2" sepspacing="0" >
				
				<Label id="Label1"  styleclass="Login_label_Question" >
					<mba:message key="ActSecQ.ActSecQLabel"/>
					
				</Label>
			</Panel>
			<mba:set var="userDetails" value="${ValueObject2}"></mba:set>
			<mba:forEach items="${ValueObject1}" var="securityQuestions" varStatus="rowCounter" begin="0">
    		<mba:set var="type" value="DATE"></mba:set>
					
					<!-- for username password -->
					<mba:choose>
					<mba:when test="${securityQuestions.mFieldType eq type}">
				<Panel id="Panel1" layout="horizontal"   styleclass="Login_Panel4"  sepspacing="0">
				
						<Label id="label2"  styleclass="Login_label_grey" >
							<mba:out value="${securityQuestions.mSecurityDesc} (${userDetails.dateFormat})"/>
						</Label>						
						
						<!-- FIXME: use datewidget instead of text bix for date; but fix dateformat not refecting first
						<Date id="Question${rowCounter.index}" format="${userDetails.dateFormat}" styleclass="Login_TXTBox_Large" Placeholder="${userDetails.dateFormat}"></Date>
						 -->
            <Input id="Question${rowCounter.index}" name="Question${rowCounter.index}" type="text"  styleclass="Login_TXTBox_Large"/>
               	
   			 	</Panel>
   			 	
   			 	</mba:when>

					<!-- forMPIN -->
					<mba:otherwise>
				<Panel id="Panel2" layout="horizontal"   styleclass="Login_Panel4" sepspacing="0">
					
					
					 
						<Label id="PassportNoLabel"  styleclass="Login_label_grey" >
							<mba:out value="${securityQuestions.mSecurityDesc}"/>
						</Label>
						<Input id="Question${rowCounter.index}" name="Question${rowCounter.index}" type="text"  styleclass="Login_TXTBox_Large"/>
						
					
					
				</Panel> 
				</mba:otherwise>
					</mba:choose>
				</mba:forEach>

				 


				<Panel id="Panel4"  layout="horizontal"  sepspacing="0"  styleclass="Login_Panel_ForButton_Question"  >
				<mba:choose>
					<mba:when test="${USER_TYPE eq '1'}">
					<Button id="Cancel" name="Cancel" type="button" value="Cancel" anchor="AndroidTab_LoginRq"  styleclass="Login_GreyButton_Small" bgimagesrc="secondary_action_grey.png">
					</mba:when>
					<mba:otherwise>
					<Button id="Cancel" name="Cancel" type="button" value="Cancel" anchor="AndroidTab_CorpLoginRq"  styleclass="Login_GreyButton_Small" bgimagesrc="secondary_action_grey.png">
					</mba:otherwise>
					</mba:choose>
						<mba:message key="ActSecQ.Button.Cancel"/>
					</Button>

					<Button id="ProceedButton" name="ProceedButton" type="submit" value="Validate_Credentials" styleclass="Login_BlueButton_Small" bgimagesrc="primary_action_blue.png" >
						<mba:message key="ActSecQ.Button.Proceed"/>
					</Button>
				</Panel> 
					
						
				</Panel>

				</Panel>

			</Panel>
		</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>