<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ExistingEBSetSecurityQuestions"
	layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<Panel id="AcTransfer_PNL_Workflow" layout="vertical"
		vscrollable="true" styleclass="RightMainPaneL_Style">
		<Panel id="from" styleclass="Transfers_Panel_Components_Help">
			<Label halign="right" styleclass="labelHeading">
				Set Security Questions
			</Label>

			<mba:Help />
		</Panel>
	
		<!-- Right Panel bottom -->
		<Panel id="Main" bgimagesrc="popup_bg.png" layout="vertical" halign="center" valign="middle"
			height="80%" width="80%" vscrollable="true">
		<!-- <Panel id="AcMails_PNL_Workflow" layout="vertical"
			vscrollable="true" styleclass="RightMainPaneL_Style"> -->
			<Panel id="Securityquestion" styleclass="Transfers_Panel_Components">
				<Label id="SecurityQuestionSubtitle" styleclass="BEN_LBL_accDetleftBold">
					<mba:message key="SECURITYQuestions.SubTitle.Securityquestions" />
				</Label>

				<Label id="Label_mobNumVal" styleclass="BEN_LBL_accDetrightBold">
					<mba:message key="SECURITYQuestions.SubTitle.Answer" />
				</Label>
			</Panel>

			<c:set var="securityQueFlag" value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
			<mba:choose>	   
				<mba:when test="${securityQueFlag eq 'Q' }">
					<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
						<Panel id="AcOpdet_PNL_TransType" styleclass="Acdem_PNL_DeamtTxn"
							layout="horizontal" sepspacing="0">
							<Input id="SECURITY_QUESTION${rowCounter.index+1}" name="SECURITY_QUESTION${rowCounter.index+1}"
								type="checkbox" styleclass="Chkbox_IMG" value="${questions.questionId}" />
		
							<Label id="AcOpdet_LBL_Debit" styleclass="security_ques">
								<mba:out value="${questions.questionDescription}" />
							</Label>
		
							<Input id="SECURITY_ANSWER${rowCounter.index+1}" name="SECURITY_ANSWER${rowCounter.index+1}"
								type="text" styleclass="security_ans" size="80" />
						</Panel>
					</mba:forEach>
		
					<!-- Forline -->
					<Panel id="Line" sepspacing="0" styleclass="Login_line">
					    <Image id="Line" imagesrc="fb_billpay_page_seperator.png"
					        styleclass="Login_BuleSeparator" umeenabled="false" />
					</Panel>
					
					<Panel id="buttons" styleclass="Login_Panel2"
						sepspacing="0" layout="horizontal">
						<Button id="BtnSkip" name="BtnSkip" type="submit" value="BtnSkip"
							bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Button.Skip" />
						</Button>
	
						<Button id="BtnContinue" name="BtnContinue" type="submit" value="BtnContinue"
							bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Selfenroll.Continue.Button" />
						</Button>
					</Panel>
				</mba:when>
			
				<mba:otherwise>
				   <jsp:forward page="AndroidTab_ExistingEBSuccess.jsp"></jsp:forward>
				</mba:otherwise>
			</mba:choose>
		</Panel>
		
		<SessKey>
			<mba:out name="SESSION_KEY" object="cache" />
		</SessKey>
		
		<mba:mbparam />

		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"
			value="AndroidTab_ExistingEBSetSecurityQuestions" hidden="1" />
	</Panel>
</Viewcontainer>
