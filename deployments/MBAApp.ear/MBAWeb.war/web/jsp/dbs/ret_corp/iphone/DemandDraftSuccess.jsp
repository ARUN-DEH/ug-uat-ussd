<%@ include file="CommonInclude.jsp" %>
<DemandDraftSuccess>
    
      <SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader>  
    
    <LogoutButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Right</Alignment>
        <Title>Logout</Title>
        <ImgSrc>logout_plain.png</ImgSrc>
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
        <Style>10.2.1_LogoutButtonStyle</Style>
    </LogoutButton>
    
    	<mba:mbparam/>
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Request Demand Draft</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
   
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>

    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle</Style>
     </SuccessPage_SuccessMessagebackgroundDisplay>

     <SuccessDisplay>
    		         <Type>Display</Type>
    		        <Content><mba:out name="SUCCESS_MESSAGE" object="cache" /></Content>
    		         <Style>10.2.1_SuccessPage_HeaderLabel_withouttick</Style>    
    		     </SuccessDisplay>
    		    
    		     
    		     <SuccessPageForm_GenericView border="0">
    		         <Type>Table</Type>
    		         <Style></Style>
    		         <Mode View="GenericView" X="5" Y="90" Width="300" height="200"/>
    		         <Canvas>
    		             <Frame X="10" Y="90" Width="300" Height="200" 
    		                   Style=""/>
    		             <Column1>
    		                 
    		                
    		                 <ok_button>
    		                     <Type>Button</Type>
    		                     <DisplayType>Image</DisplayType>
    		                     <Value>OK</Value>
    		                     <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
    		                     <ImgSrc>logout_plain.png</ImgSrc>
    		                     <Target Action="Submit">iPhone_ServiceRqs</Target>
    		                     <Frame X="120" Y="25" Width="60" Height="30" />
    		                 </ok_button>
    		 
    		           </Column1>
    		             </Canvas>
    		            
        </SuccessPageForm_GenericView> 

   
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>


</DemandDraftSuccess>
