<Panel id="AndroidTab_Header" styleclass="Title_PNL_header" sepspacing="0" >                       
       
            <Image  imagesrc="fb_titlebar.png" umeenabled="false" styleclass="Title_IMG_titleBack" />
            <Image imagesrc="logo.png" umeenabled="false" styleclass="Title_IMG_Logo" />
              
              <Panel  styleclass="WelcomeMsg_header"  >   
                          <Label  styleclass="WelcomeMsg_header1" >   
    
                                 <mba:out object="context" name="USER_PRINCIPAL"/>   
    
                          </Label>   
                          <Label styleclass="WelcomeMsg_header2"  >   
                                 <mba:out object="cache" name="LAST_LOGIN_TIME" scope="session"/>   
                         </Label>   
                          </Panel> 
              
                         
            <Panel styleclass="Title_PNL_leftpnl" >
                  <Button id="LogoutRq"  name="LogoutRq" type="button" anchor="AndroidTab_Dashboard" styleclass="Title_BTN_leftBtn" >
                </Button>
                    
                <Image styleclass="Title_IMG_leftimg" imagesrc="dashboard_icon.png" umeenabled="false" />
        </Panel>      
                           
            <Button id="AndroidTab_Logout"  name="AndroidTab_Logout" type="button" styleclass="Title_BTN_rightBtn" value="Login" anchor="#Alert1" ></Button>
                           <Alert id="Alert1" message="Do you want to logout?" styleclass="alertStyle" > 
                           <!--<mba:choose>
                                                <mba:when test="${USER_TYPE eq '1'}">
                                                      <Button id="LogoutYes" name="LogoutYes" type="button" anchor="AndroidTab_LogOut" styleclass="AlertButton1">Yes</Button>
                                                </mba:when>
                                                <mba:otherwise>
                                                      <Button id="LogoutYes" name="LogoutYes" type="button" anchor="AndroidTab_CorpLogOut" styleclass="AlertButton1">Yes</Button>
                                                </mba:otherwise>
                                          </mba:choose>
                                          
                                    --><mba:if test="${USER_TYPE eq '1' and BUILD_TYPE eq 'OTP'}">
                                          <Button id="LogoutYes" name="LogoutYes" type="button" anchor="AndroidTab_LogOut" styleclass="AlertButton1">Yes</Button>
                                    </mba:if>
                                    <mba:if test="${USER_TYPE eq '2' and BUILD_TYPE eq 'OTP'}">
                                          <Button id="LogoutYes" name="LogoutYes" type="button" anchor="AndroidTab_CorpLogOut" styleclass="AlertButton1">Yes</Button>
                                    </mba:if>
                                    <mba:if test="${BUILD_TYPE eq 'Pwd'}">
                                          <Button id="LogoutYes" name="LogoutYes" type="button" anchor="AndroidTab_LogOutPwd" styleclass="AlertButton1">Yes</Button>
                                    </mba:if>
                                                <Button id="LogoutNo" name="LogoutNo"  styleclass="AlertButton2">No</Button> 
                                    </Alert>
                           <Image styleclass="Title_IMG_rightimg"   imagesrc="logout_icon.png" umeenabled="false" />
</Panel>
