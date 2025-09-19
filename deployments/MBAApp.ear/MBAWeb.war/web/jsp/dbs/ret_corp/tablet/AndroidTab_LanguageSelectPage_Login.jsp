<%@ include file="CommonInclude.jsp"%>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_LanguageSelectPage_Login" layout="vertical" bgimagesrc="fb_login_bg.png">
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
            
            <!-- Quick Links -->
            
             	<mba:choose>
     	<mba:when test="${loginstatus eq 'Y'}">
     		<%@include file="AndroidTab_QuickLinks.jsp" %>
     	</mba:when>
     	<mba:otherwise>
			<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>	
		</mba:otherwise>
	</mba:choose>
           
            
			
            
			<!-- Right Panel Top -->
			<Panel id="Locate_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
                
				<!-- Button Panel -->
                
                
				<!-- Right Panel bottom -->
				
                    
					<Panel id="OpenHeading"  sepspacing="0" bgimagesrc="secondary_action_grey.png"
						styleclass="Locate_heading_Panel" >
						<Label id="from" styleclass="locate_main_label">
							<mba:message key="LanguageSelectPage.HeaderLabel"/>
						</Label>
                       
					</Panel>
                    
                    
		<mba:set var="bankDetails" value="${cm.cache['BANKID_LANGUAGES']}"/>
	<mba:set var="bankIDX" value="${cm.cache['BANK_IDX']}"/>
	<mba:set var="bankID" value="${cm.cache['BANK_ID']}"/>
	<mba:set var="langID" value="${cm.cache['MBLocale']}"/>
	<mba:set var="loginType" value="${cm.cache['LOGIN_TYPE']}"/>     
     <mba:set var="mesupported" value="${cm.cache['ME_SUPPORTED']}"/>
                   
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<Image imagesrc="fb_icon_question.png" umeenabled="false"
                        styleclass="Transfers_Button_Help" />
					</Panel>
				<mba:if test="${mesupported eq 'Y' && loginstatus eq 'N'}"> 
                   <Panel id="BANKID"  layout="horizontal" styleclass="Transfers_Panel_Components" sepspacing="0">
                        
                        <Label styleclass="ACop_LBL_accDetleft" width="100"><mba:message key="Transfer.BankLabel"/></Label>
                        
                        
                        <Select id="BANK_ID" name="BANK_ID" viewmode="picker"  styleclass="Transfers_Dropdown_TransferBig">
                            <Option value=""><mba:message key="Transfer.SelectOptions.SelectLabel"/></Option>
                            <mba:forEach items="${bankDetails}" var="bankDetails" varStatus="rowCounter">
                            	<Option value="<mba:out value="${bankDetails.key}"/>"
                            
                            <mba:if test="${(bankIDX eq null || bankIDX eq '') && bankID eq bankDetails.key}"> selected="1" </mba:if> 
							
							<mba:if test="${bankIDX ne null && bankIDX eq bankDetails.key}">selected="1" </mba:if> >  
                            		
                            		<mba:out value="${bankDetails.value.bankName}"/>
                            </Option>
                            
                            </mba:forEach>
                        </Select>
                        
                    </Panel>
                   </mba:if>
                   <mba:set var="bankDetails1" value="${cm.cache['BANKID_LANGUAGES']}"/> 
                                      
                    <Panel id="LANGUAGEID"  layout="horizontal" styleclass="Transfers_Panel_Components" sepspacing="0">
                        
                        <Label styleclass="ACop_LBL_accDetleft" width="100"><mba:message key="NonQuickLinkLI.Language"/></Label>
                        
                        
                        <Select id="LANGUAGE_ID" name="LANGUAGE_ID" viewmode="picker"  styleclass="Transfers_Dropdown_TransferBig">
                            <Option value=""><mba:message key="Transfer.SelectOptions.SelectLabel"/></Option>
                                                     
                            <mba:forEach items="${bankDetails1}" var="bankDetails1" varStatus="rowCounter">
					 			<mba:if test="${((bankIDX eq null) || (bankIDX eq '')) && bankID eq bankDetails1.key }">
							 		<mba:forEach items="${bankDetails1.value.langArray}" var="langDetails" varStatus="position">
					 				<Option value="<mba:out value="${langDetails.languageCode}"/>"  <mba:if test="${langID eq langDetails.languageCode}">selected="1"</mba:if>>
					 						<mba:out value="${langDetails.languageName}"/>(<mba:out value="${langDetails.languageCode}"/>)
                            			</Option>
					 				</mba:forEach>
					 			</mba:if>
					 			
					 			<mba:if test="${bankIDX ne null && bankIDX eq bankDetails1.key}">
							 		<mba:forEach items="${bankDetails1.value.langArray}" var="langDetails" varStatus="position">
					 				<Option value="<mba:out value="${langDetails.languageCode}"/>"  <mba:if test="${langID eq langDetails.languageCode}">selected="1"</mba:if>>
					 						<mba:out value="${langDetails.languageName}"/>(<mba:out value="${langDetails.languageCode}"/>)
                            			</Option>
					 				</mba:forEach>
					 			</mba:if>
					 		</mba:forEach> 
                            
                        </Select>
                        
                       
                        
                    </Panel>
                    
                    
                    
                    
                    <Panel id="line" styleclass="Transfers_Panel_Components">
                        
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
                        
                        styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
                    
                   <Panel id="ButtonPanel" styleclass="TransfersButton_Panel" sepspacing="24" layout="horizontal" >
                   
                   
                 
                 <mba:choose>
     	<mba:when test="${loginstatus eq 'Y'}">
     		
     		<Button id="LanguageSelectSet" name="LanguageSelectSet" type="submit" value="OK"  bgimagesrc="secondary_action_grey.png"  styleclass="Transfer_BlueButton_Ok">
     				<mba:message key="Button.OK"/>
     				
     		</Button>
      	</mba:when>
     	<mba:otherwise>
		   <mba:if test="${BUILDTYPE eq 'OTP'}"> 
                       
                       <Button id="Cancel" name="Cancel" type="button" value="Cancel" anchor="AndroidTab_LoginRq" bgimagesrc="secondary_action_grey.png" styleclass="Transfer_BlueButton_Ok"><mba:message key="General.Button.Cancel"/></Button>
                       <Button id="LanguageSelect" name="LanguageSelect" type="button" value="OK" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_LoginRq" styleclass="Transfer_BlueButton_Ok">
					   <mba:message key="Button.OK"/>
					   <mba:if test="${not empty (DEVICE_TYPE)&& DEVICE_TYPE eq 'iostab'}">
						<Events>
						<Event type="click" action="call_javascript" method="validateLanguageDropdown()"/>											
						 </Events>
						 </mba:if>
					   </Button>
                       </mba:if>
  					<mba:if test="${BUILDTYPE eq 'PWD'}"> 
   							
   							<Button id="Cancel" name="Cancel" type="button" value="Cancel" anchor="AndroidTab_LoginRqPassword" bgimagesrc="secondary_action_grey.png" styleclass="Transfer_BlueButton_Ok"><mba:message key="General.Button.Cancel"/></Button>
   							<Button id="LanguageSelect" name="LanguageSelect" type="button" value="OK"  bgimagesrc="primary_action_blue.png" anchor="AndroidTab_LoginRqPassword" styleclass="Transfer_BlueButton_Ok">
							<mba:message key="Button.OK"/>
							<mba:if test="${not empty (DEVICE_TYPE)&& DEVICE_TYPE eq 'iostab'}">
							<Events>
							<Event type="click" action="call_javascript" method="validateLanguageDropdown()"/>											
							</Events>
							</mba:if>
							</Button>
                       </mba:if>
						
	</mba:otherwise>
	</mba:choose>
  					</Panel>

					
					
					
					
					
             
            </Panel>
        </Panel>
			
				<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
			<mba:mbparam/>    
    </Panel>
     
</Viewcontainer>
