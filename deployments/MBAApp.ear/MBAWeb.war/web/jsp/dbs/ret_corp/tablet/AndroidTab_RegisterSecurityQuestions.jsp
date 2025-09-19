
<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_RegisterSecurityQuestions" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

      
			
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>




<Panel id="from" styleclass="Transfers_Panel_Components">
<Label  styleclass="Label_Middle" halign="center">				
						<mba:message key="Msg.SecurityQuestion"/>	
</Label>
</Panel>

 <Panel id="Securityquestion" styleclass="SelfEnrollPanel_third">
			 <Label id="SecurityQuestionSubtitle" styleclass="BEN_LBL_accDetleftBold"><mba:message key="Msg.SecurityQuestion"/></Label>

			   <Label id="Label_mobNumVal" styleclass="BEN_LBL_accDetrightBold"><mba:message key="Msg.Answer"/></Label>
		</Panel>
		
		   <mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
		   
		   
		  <Panel id="AcOpdet_PNL_TransType" styleclass="SelfEnrollPanel_third" layout="horizontal" sepspacing="0">
		
                   <Input id="SECURITY_QUESTION${rowCounter.index+1}" name="SECURITY_QUESTION${rowCounter.index+1}" type="checkbox" styleclass="Chkbox_IMG" value="<mba:out value="${questions.questionId}"/>" />
			          
			          <Label id="AcOpdet_LBL_Debit" styleclass="security_ques"  >
				       <mba:out value="${questions.questionDescription}"/>
			          </Label>
			          
			          <Input id="SECURITY_ANSWER${rowCounter.index+1}" name="SECURITY_ANSWER${rowCounter.index+1}" type="text" styleclass="BP_Text_right_Transfer" />
			</Panel>
			</mba:forEach>
		
	
	
		
		  <Panel id="buttons"  layout="horizontal" styleclass="SelfEnrollPanel_third" >
						
						 
						
						   <Button id="Skip_btn" name="Skip_btn" type="submit" value="Skip_btn"  styleclass="Button_rightGrey_TransferMain"  anchor="AndroidTab_LoginRq" bgimagesrc="secondary_action_grey.png">
								<mba:message key="Button.Skip"/>
							</Button>
						
							
							<Button id="ContinueButton" name="ContinueButton" type="submit" value="ContinueButton" 
								
								 styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
								<mba:message key="MSg.SubmitButton"/>
							</Button>
					</Panel> 
					<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_RegisterSecurityQuestions" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
			</Panel>

		
	

</Viewcontainer>