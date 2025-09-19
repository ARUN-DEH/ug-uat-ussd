<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_SelfEnrollmentOnlineDetails" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

     
			
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>
<Panel id="from" styleclass="Transfers_Panel_Components">
<Label  styleclass="Label_Middle" halign="center">				
							<mba:message key="Selfenroll.Centermsg"/>
						</Label>

</Panel>


					<Panel id="date" styleclass="SelfEnrollPanel_third">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.name"/></Label>
						<Panel id="AcOpdet_PNL_DateRange" styleclass="SelfEnrollPanel_third"  layout="horizontal" sepspacing="3" hscrollable="true">
							<Select id="Title" name="Title" placeholder="Select" viewmode="picker" styleclass="self_dropdown" marginleft="15%">
							<mba:forEach items="${SALUTATIONS_LIST_TAB}" var="title">
		                		<mba:set var="curren"><mbaParams:value key="Title"/></mba:set>
		                		<Option value="<mba:out value="${title.code}" />"
		                			<mba:if test='${curren eq title.code}'>
										selected="1"
									</mba:if>	
		    	            	><mba:out value="${title.description}" /></Option>
	        	    		</mba:forEach>    
						</Select>
						
						
	
<Input id="FirstName" name="FirstName" placeholder="FirstName" styleclass="selfEnroll_testbox_new" >
				
			
</Input>
			
			<Input id="MiddleName" name="MiddleName" placeholder="MiddleName" styleclass="selfEnroll_testbox_new">
			
			</Input>
			
			
			<Input id="LastName" name="LastName" placeholder="LastName" styleclass="selfEnroll_testbox_new">
			
			</Input>
			
			

					</Panel>
</Panel>
					<Panel id="to" styleclass="SelfEnrollPanel_third">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Selfenroll.CIF"/>
						</Label> 
						<Input id="CustomerId" name="CustomerId" type="text" size="25" styleclass="Self_textbox" />

					</Panel>

					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Selfenroll.acNo"/>
						</Label>

						<Input id="AccountNumber" name="AccountNumber" type="text"  styleclass="Self_textbox" />

					</Panel>

					<Panel id="currency" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Selfenroll.gender"/>
						</Label>

						
						<Select id="Gender" name="Gender" placeholder="Select" viewmode="picker" styleclass="self_dropdown">
							<mba:forEach items="${GENDER_LIST_TAB}" var="gender">
		                		<mba:set var="curren"><mbaParams:value key="Gender"/></mba:set>
		                		<Option value="<mba:out value="${gender.code}" />"
		                			<mba:if test='${curren eq gender.code}'>
										selected="1"
									</mba:if>	
		    	            	><mba:out value="${gender.description}" /></Option>
	        	    		</mba:forEach>    
						</Select>
 
						

					</Panel>


					<Panel id="date" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Selfenroll.DOB"/>
						</Label>

						<Date id="DOB" name="DOB" format="<mba:message key="MBTab_DateFormat"/>" styleclass="Self_textbox_small">
						</Date>

					</Panel>

					
					
					<Panel id="remarks" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.mobileNumber"/>
						</Label>
						<Input id="MobileNumber" name="MobileNumber" type="number" size="25" styleclass="Self_textbox_small" />
					</Panel>
					
					
					<Panel id="remarks" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.Email"/>
						</Label>
						<Input id="EmailId" name="EmailId" type="text" size="25" styleclass="Self_textbox" />
					</Panel>

					<Panel id="line" styleclass="SelfEnrollPanel_third">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>





					<Panel id="buttons" styleclass="SelfEnrollPanel_third"
						sepspacing="0" layout="horizontal" >
					<mba:choose>
						<mba:when test="${BUILDTYPE eq 'PWD'}">
          					<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_LoginRqPassword"  bgimagesrc="secondary_action_grey.png"
								styleclass="Button_rightGrey_TransferMain">
								<mba:message key="Selfenroll.Cancel.Button"/>
							</Button>
						</mba:when>
						<mba:otherwise>
							<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_LoginRq" bgimagesrc="secondary_action_grey.png"
								styleclass="Button_rightGrey_TransferMain">
								<mba:message key="Selfenroll.Cancel.Button"/>
							</Button>
						</mba:otherwise>
					</mba:choose>		
						<Button id="BtnContinue" name="BtnContinue" type="submit" value="BtnContinue" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					</Panel>				
					
					<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_SelfEnrollmentOnlineDetails" hidden="1" />
				<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
    	<mba:mbparam/>
					
				</Panel>
		

		
		
		


</Viewcontainer>