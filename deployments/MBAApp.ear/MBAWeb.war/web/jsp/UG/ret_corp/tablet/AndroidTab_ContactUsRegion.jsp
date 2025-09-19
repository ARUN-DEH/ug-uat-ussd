<%@include file="CommonInclude.jsp" %>	

<Viewcontainer id="AndroidTab_ContactUsRegion" layout="vertical" bgimagesrc="fb_login_bg.png">

<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set>   
    <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
           
     <mba:choose>
     	<mba:when test="${loginstatus eq 'Y'}">
     		<%@include file="AndroidTab_Header.jsp" %>	
     	</mba:when>
     	<mba:otherwise>
			<%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>	
		</mba:otherwise>
	</mba:choose>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
   	<mba:choose>
     	<mba:when test="${loginstatus eq 'Y'}">
     		<%@include file="AndroidTab_QuickLinks.jsp" %>
     	</mba:when>
     	<mba:otherwise>
			<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>	
		</mba:otherwise>
	</mba:choose>
	<mba:choose>
     	<mba:when test="${loginstatus eq 'Y'}">
     		<%@ include file="AndroidTab_MoreSubMenu.jsp" %>
     	</mba:when>
     	</mba:choose>
	   		
    		
			
			<Panel id="ContactUS_PNL_Region" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				

				<Panel id="ContactUS_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0"  >


					<Panel id="Payment_Single_Panel" styleclass="ButtonPaneL_Style" sepspacing="0" >
					
				<mba:choose>   
                 <mba:when test="${loginstatus ne 'Y'}"> 
						<Image styleclass="Generic_BTN_Image1" imagesrc="tab_selected_btn.png" umeenabled="false" />
						<Button id="Payment_BTN_SinglePayment" name="Payment_BTN_SinglePayment" anchor="AndroidTab_ContactUs&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;AUTHENTICATION_REQUEST=True&amp;CLICKED=CONTACTUS" styleclass="ButtonPaneLBTN_Style11" type="button">
							<mba:message key="ContactUs.RegionLbl"/>
						</Button>
					
				        <Image styleclass="Generic_BTN_Image2" imagesrc="tab_unselected.png" umeenabled="false" />
						<Button id="Payment_BTN_Recurring" name="Payment_BTN_Recurring" anchor="AndroidTab_ContactUsState&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;AUTHENTICATION_REQUEST=True" styleclass="ButtonPaneLBTN_Style2" type="button">
							<mba:message key="ContactUs.StateLbl"/>
						</Button> 
						</mba:when>
						
						<mba:otherwise>
							<Image styleclass="Generic_BTN_Image1" imagesrc="tab_selected_btn.png" umeenabled="false" />
						<Button id="Payment_BTN_SinglePayment" name="Payment_BTN_SinglePayment" anchor="AndroidTab_ContactUs&amp;CLICKED=CONTACTUS" styleclass="ButtonPaneLBTN_Style11" type="button">
							<mba:message key="ContactUs.RegionLbl"/>
						</Button>
					
				        <Image styleclass="Generic_BTN_Image2" imagesrc="tab_unselected.png" umeenabled="false" />
						<Button id="Payment_BTN_Recurring" name="Payment_BTN_Recurring" anchor="AndroidTab_ContactUsState" styleclass="ButtonPaneLBTN_Style2" type="button">
							<mba:message key="ContactUs.StateLbl"/>
						</Button> 
						</mba:otherwise>
						</mba:choose>

				 	 	
				 	 	<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSep_Style"/>
					</Panel>
					
					<Panel id="ContactUS_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0"  >
					
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>
				
				
				<Panel id="from" styleclass="Transfers_Panel_Components">
					<Select id="DRPDWN_REGION" name="DRPDWN_REGION"  viewmode="picker" styleclass="Contact_Dropdown">
					<Option value="-1">Select</Option>
						<mba:forEach items="${ValueObject2}" var="regionvo" >
		                	<mba:set var="region"><mbaParams:value key="param.DRPDWN_REGION"/></mba:set>
		                	<Option value="${regionvo.value }"
		                		<mba:if test="${region eq regionvo.value}">
									selected="1"
								</mba:if>	
		    	            ><mba:out value="${regionvo.displayName}"/></Option>
	        	    	</mba:forEach>    
					</Select>
				</Panel>
					

				
				
				<Panel id="ButtonPanel"  styleclass="ContactUSButton_Panel" sepspacing="0" >
					<Button id="Submit" name="Submit" type="submit" value="Login"
							styleclass="ContactUSButton" bgimagesrc="primary_action_blue.png">
							<mba:message key="ContactUs.SearchLbl"/>
					</Button>
				</Panel>
				
			
			<Input type="text" id="MBLocale" name="MBLocale" value="en" hidden="1" />
			<Input type="text" id="ISREGION" name="ISREGION" value="Y" hidden="1" />			
			<Input type="text" id="IsHTTP" name="IsHTTP" value="True" hidden="1" />
			
			<mba:choose>   
                 <mba:when test="${loginstatus ne 'Y'}">   
                                 <Input type="text" id="__AUTHENTICATE__" name="__AUTHENTICATE__" value="submit" hidden="1" />   
                                 <Input type="text" id="AUTHENTICATION_REQUEST" name="AUTHENTICATION_REQUEST" value="True" hidden="1" />   
                         </mba:when>   
                 </mba:choose> 
			
			
			

			</Panel>
			
					
		</Panel>
		
		</Panel>
		
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
    <mba:mbparam/>
	

	

</Viewcontainer>