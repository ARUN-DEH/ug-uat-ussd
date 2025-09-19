<%@ include file="CommonInclude.jsp" %>
<Common_Error>

    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style>PageTypeAlert</Style>
    </NavigationHeader> 
    
     <Alert>
                <Type>Dialog</Type> 
                <Title></Title>
                <Style></Style>  
                <Message>
                    <Type>Display</Type>
                    <Content><mba:out name="ERROR_MESSAGE" object="cache"/></Content>
                    <Style>dialogText</Style>
                </Message>
                
                <ButtonTag>
                    <Type>Button</Type> 
                    <DisplayType>DialogButton</DisplayType> 
                    <Value>Ok</Value>
                    <Target Action="Dismiss"></Target>
                </ButtonTag>
            </Alert>
      
      <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/> 


</Common_Error>