<%@ include file="CommonInclude.jsp" %>
<SMSOTPRq>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
<mba:mbparam/>  
       
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Activation</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    

    
         <TableHeaderDisplay>
                    <Type>Display</Type>
                    <Content>Please enter the SMS OTP sent to your registered mobile number</Content>
                    <Style>FMB_10.2.1_Activation_SecurityHeader_OTP</Style>
                    
                    
                </TableHeaderDisplay>

    <!--FMB_10.2.1_ChequeBookRequestSuccessHeaderGenericView -->
    <ActivationSMSOTPGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="4" Y="90" Width="312" Height="170"/>
        <Rec1>
            <Frame X="4" Y="90" Width="312" Height="170" Style=""/>
            <Column1>
                
                <ActivationSecurityQuestionGenericViewBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Frame X="0" Y="0" Width="312" Height="170" />
        <Style>FMB_10.2.1_Activation_SecurityQuestionsGenericBGImage</Style>
    </ActivationSecurityQuestionGenericViewBGImage>
                              
                
                
                <SMSOTPDisplay>
                    <Type>Display</Type>
                    <Content>SMS OTP</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="40" Width="100" Height="30" />
                    
                </SMSOTPDisplay>
                
                <SMSOTP>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd>True</Rqd>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="40" Width="150" Height="26" />
                </SMSOTP> 
            
            </Column1>
         
    
    
    <ActivationSMSOTPCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
       
         <Style>FMB_10.2.1_Activation_SMSOTPActivateButton</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="New">iPhone_LoginTabRq.xml</Target>
        <Frame X="65" Y="120" Width="80" Height="30" />
    </ActivationSMSOTPCancelButton>
    
    <Submit_SMSOTP>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
       
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
         <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
        <Frame X="155" Y="130" Width="80" Height="30" />
    </Submit_SMSOTP>
            
        </Rec1>
    </ActivationSMSOTPGenericView>     

   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	    
</SMSOTPRq>

	



