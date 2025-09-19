<%@include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ForgotPassword_OTPGenerated" layout="vertical" bgimagesrc="fb_login_bg.png">

                <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
                
                               <%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>

                                <Panel id="AcOpDet_PNL_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">

                                                <%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>
                                                
                                                <Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
                                                                
                                                		<Panel styleclass="HelpImg_PNL_generic">
									<mba:Help/>
								</Panel>
                                                                
                                                                <Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
                                                                                <Label styleclass="Login_BoldLabel1" >
                                                                                                <mba:message key="ActSuccess.WelcomeLabel"/>
                                                                                </Label>
                                                                                
                                                                                <Label  styleclass="Login_BoldLabel2">
                                                                                                <mba:message key="ActSuccess.WelcomeLabel1"/>
                                                                                </Label>
                                                                </Panel>
                                                                
                                                                <Panel id="PopupPanel" layout="vertical"  styleclass="Login_PopupBox" bgimagesrc="popup_bg.png" sepspacing="0">

                                                                                <Panel id="Panel1"  styleclass="Login_Panel2"  sepspacing="0" >
                                                                                                <Label id="Label1"  styleclass="Login_label_Question" >
                                                                                                                <mba:message key="ActSMSOTP.ActSMSOTPLabel"/>
                                                                                                </Label>
                                                                                </Panel>

                                                                                <Panel id="Panel2" layout="horizontal"  styleclass="Login_Panel4"  sepspacing="0" >
                                                                                                <Label id="label2" styleclass="Login_label_grey" >
                                                                                                                <mba:message key="ActSMSOTP.SMSOTPLabel"/>
                                                                                                </Label>
                                                                                                
                                                                                                <Input id="SMSOTP" name="SMSOTP" type="password"  styleclass="Login_TXTBox_Large"/>
                                                                                </Panel>
                
                                
                                                <Panel id="Panel3"  layout="horizontal"  sepspacing="0" styleclas="Login_Panel_Buttons_Username"    >
                                                                <mba:choose>
                                                    <mba:when test="${BUILD_TYPE eq 'Pwd'}">
                                                                                <Button id="Cancel" name="Cancel" type="button" value="Cancel" anchor="AndroidTab_LoginRqPassword"  styleclass="Login_GreyButton_Small1" bgimagesrc="secondary_action_grey.png">
                                                                                                <mba:message key="ActSecQ.Button.Cancel"/>
                                                                                </Button>
                                                                </mba:when>
                                                                                                
                                                                                <mba:otherwise>
                                                      
                                                                                <Button id="Cancel" name="Cancel" type="button" value="Cancel" anchor="AndroidTab_LoginRq"  styleclass="Login_GreyButton_Small1" bgimagesrc="secondary_action_grey.png">
                                                                                                <mba:message key="ActSecQ.Button.Cancel"/>
                                                                                </Button>
                                                                                </mba:otherwise>
                                                                                </mba:choose>
                                                                                <Button id="GenerateOTP" name="GenerateOTP" type="submit" value="GenerateOTP" styleclass="Login_BlueButton_Small2" bgimagesrc="primary_action_blue.png">
                                                                                                <mba:message key="Button.GenerateOTP"/>
                                                                                </Button>
                                                                                                                
                                                                                <Button id="ContinueRq" name="ContinueRq" type="submit" value="ContinueRq" styleclass="Login_BlueButton_Small3" bgimagesrc="primary_action_blue.png">
                                                                                                <mba:message key="ActSMSOTP.Button.Proceed"/>
                                                                                </Button>
                                                                </Panel>
                                                                
                                                                

                                                </Panel>
                                </Panel>
                                </Panel>
                </Panel>
                
                <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
                <mba:mbparam/>           

</Viewcontainer>
