<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_SetSecurityQuestions" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >

		<%@ include file="AndroidTab_Header.jsp" %>
		
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<mba:choose>
			<mba:when test="${empty(securityQueFlag)}">
			<%--here logged in quick links since this flag is set only for login --%>
			 <%@ include file="AndroidTab_QuickLinks.jsp" %>

				</mba:when>
				<mba:otherwise>
				<%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>
				</mba:otherwise>


</mba:choose>
			<!-- Right Panel Top -->
			<Panel id="AcMails_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

			<Panel styleclass="VAS_PNL_bgclor" layout="horizontal" >
			  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="SECURITYQuestions.Title"/></Label>
			</Panel>

				
				<!-- Right Panel bottom -->
		<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
				
		 <Panel id="Securityquestion" styleclass="Transfers_Panel_Components">
			 <Label id="SecurityQuestionSubtitle" styleclass="BEN_LBL_accDetleftBold"><mba:message key="SECURITYQuestions.SubTitle.Securityquestions"/></Label>

			   <Label id="Label_mobNumVal" styleclass="BEN_LBL_accDetrightBold"><mba:message key="SECURITYQuestions.SubTitle.Answer"/></Label>
		</Panel>
		
		<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
		  <Panel id="AcOpdet_PNL_TransType" styleclass="Acdem_PNL_DeamtTxn" layout="horizontal" sepspacing="0">
                   <Input id="SECURITY_QUESTION${rowCounter.index+1}" name="SECURITY_QUESTION${rowCounter.index+1}" type="checkbox" styleclass="Chkbox_IMG" value="${questions.questionId}" />
			          
			          <Label id="AcOpdet_LBL_Debit" styleclass="security_ques"  >
				        <mba:out value="${questions.questionDescription}"/>
			          </Label>
			          
			          <Input id="SECURITY_ANSWER${rowCounter.index+1}" name="SECURITY_ANSWER${rowCounter.index+1}" type="text" styleclass="security_ans" size="80"/>
			</Panel>
		</mba:forEach>
		
		
		<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image id="IMG_PageSeperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 
		
		
		          <Panel id="buttons"  layout="horizontal" styleclass="Transfers_Panel_Components"    sepspacing="24"   >
						
					        <Button id="ForceLogoutRq" name="ForceLogoutRq" type="button" value="Login"  styleclass="Button_rightGrey_TransferMain"  anchor="AndroidTab_LoginRq" bgimagesrc="secondary_action_grey.png">
								 <mba:message key="SECURITYQuestions.button.Cancel"/>
							</Button>
					
							<Button id="ConfirmRq" name="ConfirmRq" type="submit" value="SecondaryAuthPasswordAndroidRq" 
								
								 styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
								<mba:message key="SECURITYQuestions.button.submit"/>
							</Button>
					</Panel> 
		
			<!--  	
			<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="ConfirmRq" type="submit" value="ConfirmRq"  styleclass="Imps_BlueButton_Ok" bgimagesrc="primary_action_blue.png">
				<mba:message key="SECURITYQuestions.button.submit"/>
			</Button>
		</Panel>-->
			
		</Panel>
		</Panel>
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</Viewcontainer>
